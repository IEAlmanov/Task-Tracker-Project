package ru.almanov.models;

import lombok.*;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
@EqualsAndHashCode
@ToString
public class Comment {
    private int id;
    private String title;
    private String description;
    private int creatorId;
    private String taskId;
    private String creatingDate;
}
