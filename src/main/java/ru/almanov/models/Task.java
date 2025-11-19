package ru.almanov.models;

import lombok.*;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
@EqualsAndHashCode
@ToString
public class Task {
    private int id;
    private String title;
    private String description;
    private String priority;
    private String status;
    private int creatorId;
    private int projectId;
    private String creatingDate;
}
