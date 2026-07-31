import React, { useState, useEffect } from "react";
import { Modal, Button, TextField } from "../vibes";
import { COLORS } from "../constants/colors";
import { useCategories } from "../hooks/useCategories";
import { createCategory } from "../services/api";
import { getCategoryEmoji } from "../constants/categoryEmojis";

interface CategoryModalProps {
  isOpen: boolean;
  onClose: () => void;
  onCategoriesChanged?: () => void;
}

export function CategoryModal({
  isOpen,
  onClose,
  onCategoriesChanged,
}: CategoryModalProps) {
  const { categories, loading, refetch } = useCategories();
  const [newName, setNewName] = useState("");
  const [error, setError] = useState<string | null>(null);
  const [isSubmitting, setIsSubmitting] = useState(false);

    useEffect(() => {
        if (isOpen) {
            refetch();
        }
    }, [isOpen, refetch]);

  const handleAdd = async (e: React.FormEvent) => {
    e.preventDefault();
    setError(null);

    const trimmed = newName.trim();
    if (!trimmed) {
      setError("Category name is required");
      return;
    }

    setIsSubmitting(true);
    try {
      await createCategory(trimmed);
      setNewName("");
      await refetch();
      onCategoriesChanged?.();
    } catch (err) {
      setError(err instanceof Error ? err.message : "Failed to create category");
    } finally {
      setIsSubmitting(false);
    }
  };

  const listStyle: React.CSSProperties = {
    display: "flex",
    flexDirection: "column",
    gap: "0.5rem",
    maxHeight: "240px",
    overflowY: "auto",
    marginBottom: "1.5rem",
  };

  const itemStyle: React.CSSProperties = {
    display: "flex",
    alignItems: "center",
    gap: "0.75rem",
    padding: "0.5rem 0.75rem",
    borderRadius: "0.375rem",
    backgroundColor: COLORS.background.card,
  };

  const formStyle: React.CSSProperties = {
    display: "flex",
    gap: "0.5rem",
    alignItems: "flex-start",
  };

    const loadingStyle: React.CSSProperties = {
      display: "flex",
      justifyContent: "center",
      alignItems: "center",
      padding: "48px",
      fontSize: "18px",
      color: COLORS.secondary.s08,
    };

  return (
    <Modal isOpen={isOpen} onClose={onClose} title="Manage Categories">
      {loading ? (
        <div style={loadingStyle}>Loading...</div>
      ) : (
        <div style={listStyle}>
          {categories.map((category) => (
            <div key={category.id} style={itemStyle}>
              <span>{getCategoryEmoji(category.name)}</span>
              <span>{category.name}</span>
            </div>
          ))}
        </div>
      )}

      <form onSubmit={handleAdd} style={formStyle}>
        <div style={{ flex: 1 }}>
          <TextField
            placeholder="New category name"
            value={newName}
            onChange={(e) => setNewName(e.target.value)}
            error={error ?? undefined}
            fullWidth
          />
        </div>
        <Button type="submit" variant="primary" disabled={isSubmitting}>
          {isSubmitting ? "Adding..." : "Add"}
        </Button>
      </form>
    </Modal>
  );
}