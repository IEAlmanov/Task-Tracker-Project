package ru.almanov.models;

import lombok.*;

@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Builder
@EqualsAndHashCode
@ToString
public class Project {
    private int id;
    private String name;
    private String description;
    private int creatorId;
    private String creatingDate;
}
