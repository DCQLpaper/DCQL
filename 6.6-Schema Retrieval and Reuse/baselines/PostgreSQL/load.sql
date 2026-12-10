\set ON_ERROR_STOP on
SET client_encoding = 'UTF8';
BEGIN;
CREATE TEMP TABLE rq4_jsonschema_input ON COMMIT DROP AS
SELECT value AS item FROM jsonb_array_elements($rq4_jsonschema$
[
  {
    "template_id": "1929",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "铁素体不锈钢服役热老化调幅分解的相场模拟",
      "description": "高通量相场模拟基于Cahn-Hilliard理论，可以批量提交任务，批量分析结果。本工作对Fe-Cr二元相图调幅分解区域内不同温度、Cr浓度的组合进行遍历，得到整个调幅分解区域内微观结构随时间的演化。高通量模拟的结果是不同热老化温度、Cr浓度的组合在调幅分解达到稳态后所需的时间以及此时的α’和α相之间的平均浓度之差。以便为不同浓度、温度下实验得到的热老化结果的换算提供参考。",
      "type": "object",
      "properties": {
        "输入输出文件": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "File reference"
          }
        },
        "基本信息": {
          "type": "object",
          "properties": {
            "Fe": {
              "type": "array",
              "prefixItems": [
                {
                  "type": "number"
                },
                {
                  "type": "number"
                }
              ],
              "items": false,
              "minItems": 2,
              "description": "Numeric interval (at%)"
            },
            "Cr": {
              "type": "array",
              "prefixItems": [
                {
                  "type": "number"
                },
                {
                  "type": "number"
                }
              ],
              "items": false,
              "minItems": 2,
              "description": "Numeric interval (at%)"
            },
            "铁素体": {
              "type": "array",
              "prefixItems": [
                {
                  "type": "number"
                },
                {
                  "type": "number"
                }
              ],
              "items": false,
              "minItems": 2,
              "description": "Numeric interval (%)"
            },
            "模拟温度": {
              "type": "array",
              "prefixItems": [
                {
                  "type": "number"
                },
                {
                  "type": "number"
                }
              ],
              "items": false,
              "minItems": 2,
              "description": "Numeric interval (K)"
            }
          },
          "additionalProperties": false
        },
        "输入文件类型": {
          "type": "string"
        },
        "输出文件类型": {
          "type": "string"
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2039",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "元胞自动机模拟不锈钢钝化膜",
      "description": "通过建立模型模拟，得到电化学腐蚀参数",
      "type": "object",
      "properties": {
        "基本信息": {
          "type": "object",
          "properties": {
            "材料类型": {
              "type": "string"
            },
            "模拟电位": {
              "type": "number",
              "description": "Unit: V"
            },
            "平均单原子腐蚀失去电子数": {
              "type": "number"
            },
            "钝化膜内电场强度": {
              "type": "number",
              "description": "Unit: V/nm"
            },
            "模拟单位时间": {
              "type": "number",
              "description": "Unit: s"
            },
            "模拟时长": {
              "type": "number",
              "description": "Unit: s"
            },
            "模拟单位尺寸": {
              "type": "number",
              "description": "Unit: nm"
            },
            "采用方法": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "模拟的电流密度以及钝化膜厚度等数据": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "File reference"
          }
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2040",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "元胞自动机与相场微弹性模拟应力点蚀",
      "description": "结合元胞自动机方法与相场微弹性方法，模拟不同应力条件下点蚀发展",
      "type": "object",
      "properties": {
        "基本信息": {
          "type": "object",
          "properties": {
            "材料类型": {
              "type": "string"
            },
            "模拟应力": {
              "type": "number",
              "description": "Unit: MPa"
            },
            "平均单原子腐蚀失去电子数": {
              "type": "number"
            },
            "模拟温度": {
              "type": "number",
              "description": "Unit: K"
            },
            "模拟单位时间": {
              "type": "number",
              "description": "Unit: s"
            },
            "模拟单位尺寸": {
              "type": "number",
              "description": "Unit: nm"
            },
            "不锈钢摩尔体积": {
              "type": "number",
              "description": "Unit: m3·mol-1"
            },
            "采用方法": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "模拟的电流密度以及应力应变分布": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "File reference"
          }
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2051",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "点蚀坑有限元计算应力分布参数",
      "description": "通过建立三维含点蚀坑的不锈钢板模型计算点蚀坑上的应力分布",
      "type": "object",
      "properties": {
        "基本信息": {
          "type": "object",
          "properties": {
            "材料类型": {
              "type": "string"
            },
            "点蚀坑半径": {
              "type": "number",
              "description": "Unit: mm"
            },
            "点蚀坑深度": {
              "type": "number",
              "description": "Unit: mm"
            },
            "外加拉应力": {
              "type": "number",
              "description": "Unit: mm"
            },
            "采用算法": {
              "type": "string"
            },
            "点蚀坑表面Mises应力": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "Image reference"
              }
            },
            "Mises应力随时间步变化": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "File reference"
              }
            },
            "裂纹长度": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "Image reference"
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2052",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "有限元计算点蚀坑应力分布与裂纹扩展",
      "description": "通过建立三维含点蚀坑的不锈钢钢板模型计算其点蚀坑上的应力分布以及裂纹扩展",
      "type": "object",
      "properties": {
        "基本信息": {
          "type": "object",
          "properties": {
            "材料类型": {
              "type": "string"
            },
            "点蚀坑半径": {
              "type": "number",
              "description": "Unit: μm"
            },
            "点蚀坑深度": {
              "type": "number",
              "description": "Unit: μm"
            },
            "外加拉应力": {
              "type": "number",
              "description": "Unit: MPa"
            },
            "采用算法": {
              "type": "string"
            },
            "点蚀坑表面Mises应力": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "Image reference"
              }
            },
            "Mises应力随时间步变化": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "File reference"
              }
            },
            "裂纹长度": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "Image reference"
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2167",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "不锈钢点蚀坑应力分布与裂纹扩展行为的有限元模拟",
      "description": "采用有限元方法计算不锈钢点蚀坑的应力分布，采用扩展有限元法计算点蚀坑上的裂纹扩展行为",
      "type": "object",
      "properties": {
        "原始数据": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "点蚀坑形貌": {
                "type": "string"
              },
              "点蚀坑半径(μm)": {
                "type": "string"
              },
              "点蚀坑深度(μm)": {
                "type": "string"
              },
              "外加应力（MPa)": {
                "type": "string"
              },
              "预制裂纹位置": {
                "type": "string"
              },
              "结果描述": {
                "type": "string"
              },
              "结果文件": {
                "type": "array",
                "items": {
                  "type": "string",
                  "format": "uri-reference",
                  "description": "File reference"
                }
              }
            },
            "additionalProperties": false
          }
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2286",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "THU_增材制造316L不锈钢高分辨EBSD高通量表征_ver2",
      "description": "对增材制造316L不锈钢样品进行高分辨EBSD高通量表征",
      "type": "object",
      "properties": {
        "材料信息": {
          "type": "object",
          "properties": {
            "牌号": {
              "type": "string"
            },
            "生产厂商": {
              "type": "string"
            },
            "元素含量": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "Cr": {
                    "type": "number",
                    "description": "Unit: wt%"
                  },
                  "Ni": {
                    "type": "number",
                    "description": "Unit: wt%"
                  },
                  "Mo": {
                    "type": "number",
                    "description": "Unit: wt%"
                  },
                  "Mn": {
                    "type": "number",
                    "description": "Unit: wt%"
                  },
                  "Fe": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "粉末平均粒径": {
              "type": "number",
              "description": "Unit: μm"
            },
            "粉末形貌照片": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "Image reference"
              }
            }
          },
          "additionalProperties": false
        },
        "增材制造工艺": {
          "type": "object",
          "properties": {
            "增材设备": {
              "type": "string"
            },
            "工艺参数": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "激光功率": {
                    "type": "number",
                    "description": "Unit: W"
                  },
                  "扫描速度": {
                    "type": "number",
                    "description": "Unit: mm/s"
                  },
                  "粉层厚度": {
                    "type": "number",
                    "description": "Unit: μm"
                  },
                  "逐层旋转": {
                    "type": "number",
                    "description": "Unit: °"
                  },
                  "扫描策略（pattern）": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "成型样品尺寸": {
              "type": "string"
            },
            "样品致密度": {
              "type": "number",
              "description": "Unit: %"
            }
          },
          "additionalProperties": false
        },
        "EBSD制样工艺": {
          "type": "object",
          "properties": {
            "电解抛光": {
              "type": "object",
              "properties": {
                "电解液": {
                  "type": "string"
                },
                "抛光电压": {
                  "type": "number",
                  "description": "Unit: V"
                },
                "抛光时间": {
                  "type": "number",
                  "description": "Unit: s"
                },
                "备注": {
                  "type": "string"
                }
              },
              "additionalProperties": false
            },
            "震动抛光": {
              "type": "object",
              "properties": {
                "设备型号": {
                  "type": "string"
                },
                "抛光液": {
                  "type": "string"
                },
                "抛光时间": {
                  "type": "number",
                  "description": "Unit: h"
                }
              },
              "additionalProperties": false
            }
          },
          "additionalProperties": false,
          "oneOf": [
            {
              "required": [
                "电解抛光"
              ]
            },
            {
              "required": [
                "震动抛光"
              ]
            }
          ]
        },
        "EBSD实验及结果": {
          "type": "object",
          "properties": {
            "EBSD参数设置": {
              "type": "object",
              "properties": {
                "电镜型号": {
                  "type": "string"
                },
                "探头型号": {
                  "type": "string"
                },
                "binning": {
                  "type": "string"
                },
                "帧时间": {
                  "type": "string"
                },
                "帧平均": {
                  "type": "string"
                },
                "增益": {
                  "type": "string"
                },
                "扫描区域大小（μm*μm）": {
                  "type": "string"
                },
                "步长": {
                  "type": "number",
                  "description": "Unit: μm"
                }
              },
              "additionalProperties": false
            },
            "EBSD结果": {
              "type": "object",
              "properties": {
                "有存储花样": {
                  "type": "object",
                  "properties": {
                    "处理后的花样照片": {
                      "type": "array",
                      "items": {
                        "type": "string",
                        "format": "uri-reference",
                        "description": "Image reference"
                      }
                    },
                    "花样对应欧拉角": {
                      "type": "array",
                      "items": {
                        "type": "object",
                        "properties": {
                          "Φ1": {
                            "type": "string"
                          },
                          "φ": {
                            "type": "string"
                          },
                          "Φ2": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "处理结果（IPF、KAM等）": {
                      "type": "array",
                      "items": {
                        "type": "array",
                        "items": {
                          "type": "string",
                          "format": "uri-reference",
                          "description": "Image reference"
                        }
                      }
                    },
                    "CTF文件": {
                      "type": "array",
                      "items": {
                        "type": "string",
                        "format": "uri-reference",
                        "description": "File reference"
                      }
                    }
                  },
                  "additionalProperties": false
                },
                "未存储花样": {
                  "type": "object",
                  "properties": {
                    "处理结果（IPF、KAM等）": {
                      "type": "array",
                      "items": {
                        "type": "array",
                        "items": {
                          "type": "string",
                          "format": "uri-reference",
                          "description": "Image reference"
                        }
                      }
                    },
                    "CTF文件": {
                      "type": "array",
                      "items": {
                        "type": "string",
                        "format": "uri-reference",
                        "description": "File reference"
                      }
                    }
                  },
                  "additionalProperties": false
                }
              },
              "additionalProperties": false,
              "oneOf": [
                {
                  "required": [
                    "有存储花样"
                  ]
                },
                {
                  "required": [
                    "未存储花样"
                  ]
                }
              ]
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2313",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "THU_EBSD花样与对应晶体学取向",
      "description": "高分辨EBSD探头采集增材制造316L不锈钢局部区域菊池带花样并得到晶体学取向",
      "type": "object",
      "properties": {
        "增材制样信息": {
          "type": "object",
          "properties": {
            "粉末生产厂商": {
              "type": "string"
            },
            "增材制造设备型号": {
              "type": "string"
            },
            "激光功率": {
              "type": "number",
              "description": "Unit: W"
            },
            "激光扫描速度": {
              "type": "number",
              "description": "Unit: mm/s"
            },
            "其他增材工艺参数": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "EBSD制样信息": {
          "type": "object",
          "properties": {
            "制样方法": {
              "type": "string"
            },
            "抛光液": {
              "type": "string"
            },
            "电解抛光电压": {
              "type": "number",
              "description": "Unit: V"
            },
            "抛光时间": {
              "type": "number",
              "description": "Unit: s"
            },
            "备注": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "EBSD参数设置": {
          "type": "object",
          "properties": {
            "电镜型号": {
              "type": "string"
            },
            "探头型号": {
              "type": "string"
            },
            "扫描区域大小（μm*μm）": {
              "type": "string"
            },
            "步长": {
              "type": "number",
              "description": "Unit: μm"
            },
            "加速电压": {
              "type": "number",
              "description": "Unit: kV"
            },
            "工作距离": {
              "type": "number",
              "description": "Unit: mm"
            },
            "binning": {
              "type": "string"
            },
            "帧时间": {
              "type": "number",
              "description": "Unit: ms"
            },
            "帧平均": {
              "type": "string"
            },
            "增益": {
              "type": "string"
            },
            "扫描区域扫描时间": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "各像素点EBSD花样": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "各像素点晶体学取向": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "Φ1": {
                "type": "string"
              },
              "φ": {
                "type": "string"
              },
              "Φ2": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2817",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "元胞自动机不锈钢点蚀生长模拟",
      "description": "元胞自动机不锈钢点蚀生长计算结果，通过元胞自动机方法建立了不锈钢亚稳态点蚀和稳态点蚀损伤模型。模型定义了体系的元胞空间、元胞种类、电化学局部演化规则，获得了元胞自动机介观参量和点蚀宏观特性的映射表征关系，再现了亚稳态点蚀和稳态点蚀实时生长和转变机制。",
      "type": "object",
      "properties": {
        "腐蚀概率Pc": {
          "type": "number",
          "description": "Unit:  "
        },
        "钝化概率Pp": {
          "type": "number",
          "description": "Unit:  "
        },
        "溶解概率Pd": {
          "type": "number",
          "description": "Unit:  "
        },
        "盐膜生成概率Ps": {
          "type": "number",
          "description": "Unit:  "
        },
        "盐膜水解概率Ph": {
          "type": "number",
          "description": "Unit:  "
        },
        "盐膜水解释放氢离子数S": {
          "type": "number",
          "description": "Unit:  "
        },
        "晶格常数c": {
          "type": "number",
          "description": "Unit: nm"
        },
        "时间步长dt": {
          "type": "number",
          "description": "Unit: s"
        },
        "氢离子扩散系数": {
          "type": "number",
          "description": "Unit: cm^2s^-1"
        },
        "电位降VIR": {
          "type": "number"
        },
        "时间": {
          "type": "number",
          "description": "Unit: s"
        },
        "电流": {
          "type": "number",
          "description": "Unit: ma"
        },
        "电流密度": {
          "type": "number",
          "description": "Unit: A/cm2"
        },
        "蚀坑半径": {
          "type": "number",
          "description": "Unit: mm"
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "3150",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "Fe合金电化学腐蚀模拟",
      "description": "不锈钢腐蚀行为模拟",
      "type": "object",
      "properties": {
        "项目名称": {
          "type": "string"
        },
        "研究课题": {
          "type": "string"
        },
        "研究体系": {
          "type": "string"
        },
        "计算性能": {
          "type": "string"
        },
        "输入文件": {
          "type": "object",
          "properties": {
            "结构文件": {
              "type": "string",
              "format": "uri-reference",
              "description": "File reference"
            },
            "参数控制文件": {
              "type": "string",
              "format": "uri-reference",
              "description": "File reference"
            },
            "赝势文件": {
              "type": "string",
              "format": "uri-reference",
              "description": "File reference"
            },
            "K点文件": {
              "type": "string",
              "format": "uri-reference",
              "description": "File reference"
            }
          },
          "additionalProperties": false
        },
        "结果文件": {
          "type": "object",
          "properties": {
            "log及主要数据文件": {
              "type": "string",
              "format": "uri-reference",
              "description": "File reference"
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false,
      "required": [
        "项目名称"
      ]
    },
    "schema_constraints": {}
  },
  {
    "template_id": "3166",
    "domain": "stainless-steel",
    "category": 99,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "不锈钢应力腐蚀裂纹萌生与扩展蒙特卡罗模拟",
      "description": "不锈钢应力腐蚀裂纹萌生与扩展蒙特卡罗模拟",
      "type": "object",
      "properties": {
        "单位名称": {
          "type": "string"
        },
        "项目名称": {
          "type": "string"
        },
        "项目编号": {
          "type": "string"
        },
        "课题名称": {
          "type": "string"
        },
        "课题编号": {
          "type": "string"
        },
        "模拟条件": {
          "type": "object",
          "properties": {
            "stress": {
              "type": "string"
            },
            "temperature": {
              "type": "string"
            },
            "模拟参数": {
              "type": "object",
              "properties": {
                "theta_i": {
                  "type": "string"
                },
                "A": {
                  "type": "string"
                },
                "B": {
                  "type": "string"
                },
                "C": {
                  "type": "string"
                }
              },
              "additionalProperties": false
            }
          },
          "additionalProperties": false
        },
        "模拟文件": {
          "type": "object",
          "properties": {
            "输出文件": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "File reference"
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "4255",
    "domain": "stainless-steel",
    "category": 113,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "316H高温疲劳性能",
      "description": "本项目平台数据库（https://data.material-online.com/database/index2/）存储数据：316H高温疲劳性能，涉及计算软件ABAQUS",
      "type": "object",
      "properties": {
        "数据主键": {
          "type": "string"
        },
        "测量名称": {
          "type": "string"
        },
        "对应字段值": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "数据主键"
      ]
    },
    "schema_constraints": {
      "identifier": "数据主键"
    }
  },
  {
    "template_id": "4288",
    "domain": "stainless-steel",
    "category": 140,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "316H高温疲劳循环寿命计算",
      "description": "固定轧制条件下不同应变幅316H高温疲劳循环寿命\n",
      "type": "object",
      "properties": {
        "材料牌号": {
          "type": "string"
        },
        "316H管道成分（wt（%））": {
          "type": "string"
        },
        "316H管道平均晶粒尺寸（μm）": {
          "type": "string"
        },
        "316H管道轧制沿着轴向的前进速度（mm/s）": {
          "type": "string"
        },
        "316H管道轧制的管坯温度（℃）": {
          "type": "string"
        },
        "316H管道高温疲劳温度（℃）": {
          "type": "string"
        },
        "应变幅Δεa（%）": {
          "type": "string"
        },
        "应变比R": {
          "type": "string"
        },
        "应变范围Δεt（%）": {
          "type": "string"
        },
        "循环次数（个）": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "材料牌号"
      ]
    },
    "schema_constraints": {
      "identifier": "材料牌号"
    }
  },
  {
    "template_id": "4289",
    "domain": "stainless-steel",
    "category": 140,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "316H高温疲劳循环寿命计算的S-N曲线",
      "description": "天津大学-赵雷-ABAQUS-2",
      "type": "object",
      "properties": {
        "材料牌号": {
          "type": "string"
        },
        "316H管道成分（wt（%））": {
          "type": "string"
        },
        "基本信息或数据来源": {
          "type": "string"
        },
        "图片": {
          "type": "string",
          "format": "uri-reference",
          "description": "Image reference"
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {
      "identifier": "数据ID"
    }
  },
  {
    "template_id": "4291",
    "domain": "stainless-steel",
    "category": 140,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "316H管道轧制晶粒尺寸计算",
      "description": "固定轧制条件下316H管道轧制晶粒尺寸",
      "type": "object",
      "properties": {
        "材料牌号": {
          "type": "string"
        },
        "钢成分质量分数": {
          "type": "string"
        },
        "基本信息数据来源": {
          "type": "string"
        },
        "316H钢管初始内径": {
          "type": "string"
        },
        "316H钢管壁厚": {
          "type": "string"
        },
        "316H钢管长度": {
          "type": "string"
        },
        "316H钢管锥模施加沿轴向的前进速度": {
          "type": "string"
        },
        "316H钢管管坯温度": {
          "type": "string"
        },
        "平均晶粒度（μm）": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "材料牌号"
      ]
    },
    "schema_constraints": {
      "identifier": "材料牌号"
    }
  },
  {
    "template_id": "4293",
    "domain": "stainless-steel",
    "category": 140,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "316H材料流动应力及热物理性能计算",
      "description": "316H奥氏体不锈钢材料流动应力，弹性模量，泊松比，电导率，导热系数，线膨胀系数\n",
      "type": "object",
      "properties": {
        "材料牌号": {
          "type": "string"
        },
        "基本信息_数据来源": {
          "type": "string"
        },
        "钢_成分_质量分数": {
          "type": "string"
        },
        "316H奥氏体不锈钢流动应力": {
          "type": "string"
        },
        "316H奥氏体不锈钢不同温度弹性模量": {
          "type": "string"
        },
        "316H奥氏体不锈钢不同温度电导率": {
          "type": "string"
        },
        "316H奥氏体不锈钢不同温度导热系数": {
          "type": "string"
        },
        "316H奥氏体不锈钢不同温度线膨胀系数": {
          "type": "string"
        },
        "316H奥氏体不锈钢不同温度泊松比": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "材料牌号"
      ]
    },
    "schema_constraints": {
      "identifier": "材料牌号"
    }
  },
  {
    "template_id": "4294",
    "domain": "stainless-steel",
    "category": 113,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "不锈钢样品信息与源数据",
      "description": "本项目平台数据库（https://data.material-online.com/database/index2/存储数据：不锈钢样品信息与源数据，主要用来存放不锈钢材料样品信息的静态数据，主要包括材料的id（主键）、化学成分、成分含量比例、制备技术、制备条件等。",
      "type": "object",
      "properties": {
        "不锈钢类别id": {
          "type": "string"
        },
        "不锈钢名称": {
          "type": "string"
        },
        "成分": {
          "type": "string"
        },
        "表征原始数据": {
          "type": "string"
        },
        "测量条件": {
          "type": "string"
        },
        "测量数据名称": {
          "type": "string"
        },
        "测量数据值": {
          "type": "string"
        },
        "材料静态信息关联表外键id": {
          "type": "string"
        },
        "成分含量比例": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "不锈钢类别id"
      ]
    },
    "schema_constraints": {
      "identifier": "不锈钢类别id"
    }
  },
  {
    "template_id": "4391",
    "domain": "stainless-steel",
    "category": 140,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "不锈钢—PREN腐蚀数据",
      "description": "涵盖三大类不锈钢特殊钢材料：铁素体不锈钢、奥氏体不锈钢和双相不锈钢的点蚀PREN值模拟计算结果",
      "type": "object",
      "properties": {
        "基本信息": {
          "type": "object",
          "properties": {
            "数据来源": {
              "type": "string"
            },
            "上传日期": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "钢": {
          "type": "object",
          "properties": {
            "钢种ID": {
              "type": "string"
            },
            "钢种名称": {
              "type": "string"
            },
            "钢种类别": {
              "type": "string"
            },
            "成分": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "元素名称": {
                    "type": "string"
                  },
                  "质量分数": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "备注": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "实验": {
          "type": "object",
          "properties": {
            "测试名称": {
              "type": "string"
            },
            "测试": {
              "type": "object",
              "properties": {
                "耐点蚀当量": {
                  "type": "string"
                }
              },
              "additionalProperties": false
            }
          },
          "additionalProperties": false
        },
        "不锈钢特腐蚀数据——计算": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "不锈钢特腐蚀数据——计算"
      ]
    },
    "schema_constraints": {
      "identifier": "不锈钢特腐蚀数据——计算"
    }
  },
  {
    "template_id": "4394",
    "domain": "stainless-steel",
    "category": 140,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "特殊钢腐蚀实验数据",
      "description": "涵盖60余种不锈钢特殊钢材料的腐蚀数据，包括：点蚀、晶间腐蚀、缝隙腐蚀、均匀腐蚀",
      "type": "object",
      "properties": {
        "基本信息": {
          "type": "object",
          "properties": {
            "数据来源": {
              "type": "string"
            },
            "上传日期": {
              "type": "string"
            },
            "doi": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "钢": {
          "type": "object",
          "properties": {
            "钢种类别": {
              "type": "string"
            },
            "成分": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "质量分数": {
                    "type": "string"
                  },
                  "元素名称": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "钢种名称": {
              "type": "string"
            },
            "钢种ID": {
              "type": "string"
            },
            "备注": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "实验": {
          "type": "object",
          "properties": {
            "测试名称": {
              "type": "string"
            },
            "测试": {
              "type": "object",
              "properties": {
                "耐点蚀当量": {
                  "type": "object",
                  "properties": {
                    "耐点蚀当量记录": {
                      "type": "string"
                    }
                  },
                  "additionalProperties": false
                },
                "电化学测试": {
                  "type": "object",
                  "properties": {
                    "临界点蚀温度": {
                      "type": "object",
                      "properties": {
                        "结果": {
                          "type": "object",
                          "properties": {
                            "临界点蚀温度": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        },
                        "信息": {
                          "type": "object",
                          "properties": {
                            "初始温度": {
                              "type": "string"
                            },
                            "溶液": {
                              "type": "array",
                              "items": {
                                "type": "object",
                                "properties": {
                                  "溶质": {
                                    "type": "string"
                                  },
                                  "浓度": {
                                    "type": "object",
                                    "properties": {
                                      "摩尔分数": {
                                        "type": "string"
                                      },
                                      "质量分数": {
                                        "type": "string"
                                      }
                                    },
                                    "additionalProperties": false
                                  }
                                },
                                "additionalProperties": false
                              }
                            },
                            "测试面积": {
                              "type": "string"
                            },
                            "加热速度": {
                              "type": "string"
                            },
                            "极化电位": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "additionalProperties": false
                    },
                    "点蚀极化测试": {
                      "type": "object",
                      "properties": {
                        "结果": {
                          "type": "object",
                          "properties": {
                            "点蚀破裂电位": {
                              "type": "string"
                            },
                            "没有点蚀": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        },
                        "信息": {
                          "type": "object",
                          "properties": {
                            "扫描速率": {
                              "type": "string"
                            },
                            "溶液": {
                              "type": "array",
                              "items": {
                                "type": "object",
                                "properties": {
                                  "溶质": {
                                    "type": "string"
                                  },
                                  "浓度": {
                                    "type": "object",
                                    "properties": {
                                      "质量分数": {
                                        "type": "string"
                                      },
                                      "摩尔分数": {
                                        "type": "string"
                                      }
                                    },
                                    "additionalProperties": false
                                  }
                                },
                                "additionalProperties": false
                              }
                            },
                            "测试面积": {
                              "type": "string"
                            },
                            "温度": {
                              "type": "string"
                            },
                            "初始电位": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "additionalProperties": false
                    },
                    "双环电化学动电位再活化法": {
                      "type": "object",
                      "properties": {
                        "结果": {
                          "type": "object",
                          "properties": {
                            "最大再活化电流密度": {
                              "type": "string"
                            },
                            "晶界腐蚀敏感性": {
                              "type": "string"
                            },
                            "最大活化电流密度": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        },
                        "信息": {
                          "type": "object",
                          "properties": {
                            "扫描速率": {
                              "type": "string"
                            },
                            "溶液": {
                              "type": "array",
                              "items": {
                                "type": "object",
                                "properties": {
                                  "溶质": {
                                    "type": "string"
                                  },
                                  "浓度": {
                                    "type": "object",
                                    "properties": {
                                      "摩尔分数": {
                                        "type": "string"
                                      }
                                    },
                                    "additionalProperties": false
                                  }
                                },
                                "additionalProperties": false
                              }
                            },
                            "测试面积": {
                              "type": "string"
                            },
                            "温度": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "additionalProperties": false
                    },
                    "恒电流腐刻": {
                      "type": "object",
                      "properties": {
                        "信息": {
                          "type": "object",
                          "properties": {
                            "溶液": {
                              "type": "array",
                              "items": {
                                "type": "object",
                                "properties": {
                                  "溶质": {
                                    "type": "string"
                                  },
                                  "浓度": {
                                    "type": "object",
                                    "properties": {
                                      "质量分数": {
                                        "type": "string"
                                      }
                                    },
                                    "additionalProperties": false
                                  }
                                },
                                "additionalProperties": false
                              }
                            },
                            "测试面积": {
                              "type": "string"
                            },
                            "温度": {
                              "type": "string"
                            },
                            "电流密度": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "additionalProperties": false
                    }
                  },
                  "additionalProperties": false
                },
                "浸泡测试": {
                  "type": "object",
                  "properties": {
                    "结果": {
                      "type": "array",
                      "items": {
                        "type": "object",
                        "properties": {
                          "测试后的质量": {
                            "type": "string"
                          },
                          "腐蚀速率": {
                            "type": "string"
                          },
                          "循环次数": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "信息": {
                      "type": "object",
                      "properties": {
                        "溶液状态": {
                          "type": "object",
                          "properties": {
                            "温度": {
                              "type": "string"
                            },
                            "沸腾": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        },
                        "每个循环的时间": {
                          "type": "string"
                        },
                        "溶液": {
                          "type": "array",
                          "items": {
                            "type": "object",
                            "properties": {
                              "溶质": {
                                "type": "string"
                              },
                              "浓度": {
                                "type": "object",
                                "properties": {
                                  "质量分数": {
                                    "type": "string"
                                  }
                                },
                                "additionalProperties": false
                              }
                            },
                            "additionalProperties": false
                          }
                        },
                        "样品尺寸": {
                          "type": "object",
                          "properties": {
                            "长": {
                              "type": "string"
                            },
                            "宽": {
                              "type": "string"
                            },
                            "高": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        },
                        "质量": {
                          "type": "string"
                        },
                        "循环次数": {
                          "type": "string"
                        },
                        "溶质含量": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  },
                  "additionalProperties": false
                }
              },
              "additionalProperties": false
            }
          },
          "additionalProperties": false
        },
        "热处理": {
          "type": "object",
          "properties": {
            "样品名称": {
              "type": "string"
            },
            "热处理": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "温度": {
                    "type": "string"
                  },
                  "时间": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "备注": {
              "type": "string"
            },
            "未热处理": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "表征": {
          "type": "object",
          "properties": {
            "备注": {
              "type": "string"
            },
            "图片": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "File reference"
              }
            },
            "图片名称": {
              "type": "string"
            },
            "标尺": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "备注": {
          "type": "string"
        },
        "不锈钢特殊钢腐蚀数据": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "不锈钢特殊钢腐蚀数据"
      ]
    },
    "schema_constraints": {
      "identifier": "不锈钢特殊钢腐蚀数据"
    }
  },
  {
    "template_id": "5705",
    "domain": "stainless-steel",
    "category": 238,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "生产数据-各流程融合",
      "description": "融合不锈钢油井管生产各流程数据",
      "type": "object",
      "properties": {
        "融合不锈钢油井管生产各流程数据": {
          "type": "string"
        },
        "不锈钢油井管产品型号": {
          "type": "object",
          "properties": {
            "外径": {
              "type": "number",
              "description": "Unit: mm"
            },
            "壁厚": {
              "type": "number",
              "description": "Unit: mm"
            }
          },
          "additionalProperties": false
        },
        "熔炼数据": {
          "type": "object",
          "properties": {
            "出钢温度": {
              "type": "number",
              "description": "Unit: ℃"
            },
            "LF终温": {
              "type": "number",
              "description": "Unit: ℃"
            },
            "VD进泵时间": {
              "type": "number"
            },
            "VD高真空时间": {
              "type": "number"
            },
            "VD镇静时间": {
              "type": "number"
            },
            "平均过热度": {
              "type": "number"
            },
            "平均拉速": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "穿孔数据": {
          "type": "object",
          "properties": {
            "软抱紧力": {
              "type": "object",
              "properties": {
                "软抱紧力1": {
                  "type": "string"
                },
                "软抱紧力2": {
                  "type": "string"
                },
                "软抱紧力3": {
                  "type": "string"
                },
                "软抱紧力4": {
                  "type": "string"
                },
                "软抱紧力5": {
                  "type": "string"
                },
                "软抱紧力6": {
                  "type": "string"
                }
              },
              "additionalProperties": false
            },
            "上下辊冲击电流与平均电流": {
              "type": "object",
              "properties": {
                "上辊冲击电流": {
                  "type": "string"
                },
                "上辊平均电流": {
                  "type": "string"
                },
                "下辊冲击电流": {
                  "type": "string"
                },
                "\t下辊平均电流": {
                  "type": "string"
                }
              },
              "additionalProperties": false
            },
            "倾角": {
              "type": "string"
            },
            "准备时间": {
              "type": "string"
            },
            "前伸量": {
              "type": "string"
            },
            "咬入时间": {
              "type": "string"
            },
            "回退电流(%)": {
              "type": "string"
            },
            "快速2(%)": {
              "type": "string"
            },
            "慢速(%)": {
              "type": "string"
            },
            "盘踞": {
              "type": "number"
            },
            "盘速": {
              "type": "number"
            },
            "盘高L": {
              "type": "number"
            },
            "盘高R": {
              "type": "number"
            },
            "空减长度_穿孔": {
              "type": "string"
            },
            "管坯重量": {
              "type": "number"
            },
            "纯轧时间": {
              "type": "number"
            },
            "辅助时间": {
              "type": "number"
            },
            "辊距": {
              "type": "number"
            },
            "辊速": {
              "type": "number"
            },
            "速降": {
              "type": "number"
            },
            "顶杆位": {
              "type": "number"
            },
            "顶杆位置": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "连轧数据": {
          "type": "object",
          "properties": {
            "机架转速与辊缝调整": {
              "type": "object",
              "properties": {
                "1-机架转速调整": {
                  "type": "string"
                },
                "1-机架辊缝调整": {
                  "type": "string"
                },
                "2-机架转速调整": {
                  "type": "string"
                },
                "2-机架辊缝调整": {
                  "type": "string"
                },
                "3-机架转速调整": {
                  "type": "string"
                },
                "3-机架辊缝调整": {
                  "type": "string"
                },
                "4-机架转速调整": {
                  "type": "string"
                },
                "4-机架辊缝调整": {
                  "type": "string"
                },
                "5-机架转速调整": {
                  "type": "string"
                },
                "5-机架辊缝调整": {
                  "type": "string"
                },
                "6-机架转速调整": {
                  "type": "string"
                },
                "6-机架辊缝调整": {
                  "type": "string"
                },
                "7-机架转速调整": {
                  "type": "string"
                },
                "7-机架辊缝调整": {
                  "type": "string"
                },
                "8-机架转速调整": {
                  "type": "string"
                },
                "8-机架辊缝调整": {
                  "type": "string"
                }
              },
              "additionalProperties": false
            },
            "AF": {
              "type": "string"
            },
            "AR": {
              "type": "string"
            },
            "PV": {
              "type": "string"
            },
            "SF": {
              "type": "string"
            },
            "空减长度_连轧": {
              "type": "string"
            },
            "芯补修改": {
              "type": "string"
            },
            "连轧长度": {
              "type": "string"
            },
            "空减长度": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "张减数据": {
          "type": "object",
          "properties": {
            "WTCA": {
              "type": "string"
            },
            "头部A因子": {
              "type": "string"
            },
            "头部CEC机架数": {
              "type": "string"
            },
            "尾部A因子": {
              "type": "string"
            },
            "尾部CEC机架数": {
              "type": "string"
            },
            "干涉强度": {
              "type": "string"
            },
            "延迟级": {
              "type": "string"
            },
            "引导值": {
              "type": "string"
            },
            "张减长度": {
              "type": "number"
            },
            "电流": {
              "type": "object",
              "properties": {
                "电流1": {
                  "type": "number"
                },
                "电流2": {
                  "type": "number"
                },
                "电流3": {
                  "type": "number"
                },
                "电流4": {
                  "type": "number"
                },
                "电流5": {
                  "type": "number"
                },
                "电流6": {
                  "type": "number"
                },
                "电流7": {
                  "type": "number"
                },
                "电流8": {
                  "type": "number"
                },
                "电流9": {
                  "type": "number"
                },
                "电流10": {
                  "type": "number"
                },
                "电流11": {
                  "type": "number"
                },
                "电流12": {
                  "type": "number"
                },
                "电流13": {
                  "type": "number"
                },
                "电流14": {
                  "type": "number"
                },
                "电流15": {
                  "type": "number"
                },
                "电流16": {
                  "type": "number"
                },
                "电流17": {
                  "type": "number"
                },
                "电流18": {
                  "type": "number"
                },
                "电流19": {
                  "type": "number"
                },
                "电流20": {
                  "type": "number"
                },
                "电流21": {
                  "type": "number"
                },
                "电流22": {
                  "type": "number"
                },
                "电流23": {
                  "type": "number"
                },
                "电流24": {
                  "type": "number"
                },
                "电流25": {
                  "type": "number"
                },
                "电流26": {
                  "type": "number"
                },
                "电流27": {
                  "type": "number"
                },
                "电流28": {
                  "type": "number"
                }
              },
              "additionalProperties": false
            },
            "转速": {
              "type": "object",
              "properties": {
                "转速1": {
                  "type": "number"
                },
                "转速2": {
                  "type": "number"
                },
                "转速3": {
                  "type": "number"
                },
                "转速4": {
                  "type": "number"
                },
                "转速5": {
                  "type": "number"
                },
                "转速6": {
                  "type": "number"
                },
                "转速7": {
                  "type": "number"
                },
                "转速8": {
                  "type": "number"
                },
                "转速9": {
                  "type": "number"
                },
                "转速10": {
                  "type": "number"
                },
                "转速11": {
                  "type": "number"
                },
                "转速12": {
                  "type": "number"
                },
                "转速13": {
                  "type": "number"
                },
                "转速14": {
                  "type": "number"
                },
                "转速15": {
                  "type": "number"
                },
                "转速16": {
                  "type": "number"
                },
                "转速17": {
                  "type": "number"
                },
                "转速18": {
                  "type": "number"
                },
                "转速19": {
                  "type": "number"
                },
                "转速20": {
                  "type": "number"
                },
                "转速21": {
                  "type": "number"
                },
                "转速22": {
                  "type": "number"
                },
                "转速23": {
                  "type": "number"
                },
                "转速24": {
                  "type": "number"
                },
                "转速25": {
                  "type": "number"
                },
                "转速26": {
                  "type": "number"
                },
                "转速27": {
                  "type": "number"
                },
                "转速28": {
                  "type": "number"
                }
              },
              "additionalProperties": false
            },
            "连轧壁厚": {
              "type": "number"
            },
            "连轧外径": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "热处理数据": {
          "type": "object",
          "properties": {
            "高压水": {
              "type": "string"
            },
            "再加热炉t1": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "再加热炉t2": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "再加热炉t3": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "再加热炉t4": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "再加热炉t5": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "再加热炉t6": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "环形炉t1": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "环形炉t2": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "环形炉t3": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "环形炉t4": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "环形炉t5": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            },
            "环形炉t6": {
              "type": "object",
              "properties": {
                "平均值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最大值": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "最小值": {
                  "type": "number",
                  "description": "Unit: ℃"
                }
              },
              "additionalProperties": false
            }
          },
          "additionalProperties": false
        },
        "性能数据": {
          "type": "object",
          "properties": {
            "最终产品规格": {
              "type": "object",
              "properties": {
                "实际外径": {
                  "type": "number",
                  "description": "Unit: mm"
                },
                "实际壁厚": {
                  "type": "number",
                  "description": "Unit: mm"
                }
              },
              "additionalProperties": false
            },
            "产品成分": {
              "type": "object",
              "properties": {
                "全铝": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "固溶铝": {
                  "type": "number"
                },
                "氢": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "氧": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "氮": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "砷": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "硅": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "硫": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "硼": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "碳": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "磷": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "钒": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "钙": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "钛": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "钨": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "钼": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "铅": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "铈": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "铋": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "铌": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "铜": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "铬": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "锆": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "锌": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "锑": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "锡": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "锰": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "镍": {
                  "type": "number",
                  "description": "Unit: wt%"
                },
                "镧": {
                  "type": "number",
                  "description": "Unit: wt%"
                }
              },
              "additionalProperties": false
            },
            "抗硫性能数据": {
              "type": "object",
              "properties": {
                "合格率": {
                  "type": "number",
                  "description": "Unit: %"
                },
                "最小承载时间": {
                  "type": "number",
                  "description": "Unit: h"
                },
                "试样形状说明": {
                  "type": "string"
                },
                "试验应力1": {
                  "type": "number",
                  "description": "Unit: MPa"
                },
                "承载时间1": {
                  "type": "number",
                  "description": "Unit: h"
                },
                "初始PH值1": {
                  "type": "number"
                },
                "结束PH值1": {
                  "type": "number"
                },
                "试验应力2": {
                  "type": "number",
                  "description": "Unit: MPa"
                },
                "承载时间2": {
                  "type": "number",
                  "description": "Unit: h"
                },
                "初始PH值2": {
                  "type": "number"
                },
                "结束PH值2": {
                  "type": "number"
                },
                "试验应力3": {
                  "type": "number",
                  "description": "Unit: MPa"
                },
                "承载时间3": {
                  "type": "number",
                  "description": "Unit: h"
                },
                "初始PH值3": {
                  "type": "number"
                },
                "结束PH值3": {
                  "type": "number"
                },
                "抗硫临界应力因子1": {
                  "type": "number",
                  "description": "Unit: MPa·√m"
                },
                "抗硫临界应力因子2": {
                  "type": "number",
                  "description": "Unit: MPa·√m"
                },
                "抗硫临界应力因子3": {
                  "type": "number",
                  "description": "Unit: MPa·√m"
                },
                "试验时间": {
                  "type": "number"
                },
                "性能判定代码": {
                  "type": "number"
                },
                "最大抗硫因子": {
                  "type": "number",
                  "description": "Unit: MPa·√m"
                },
                "最小抗硫因子": {
                  "type": "number",
                  "description": "Unit: MPa·√m"
                },
                "平均抗硫因子": {
                  "type": "number",
                  "description": "Unit: MPa·√m"
                }
              },
              "additionalProperties": false
            },
            "力学性能": {
              "type": "object",
              "properties": {
                "拉伸性能": {
                  "type": "object",
                  "properties": {
                    "平均屈服强度": {
                      "type": "number",
                      "description": "Unit: MPa"
                    },
                    "最大屈服强度": {
                      "type": "number",
                      "description": "Unit: MPa"
                    },
                    "最小屈服强度": {
                      "type": "number",
                      "description": "Unit: MPa"
                    },
                    "平均抗拉强度": {
                      "type": "number",
                      "description": "Unit: MPa"
                    },
                    "最大抗拉强度": {
                      "type": "number"
                    },
                    "最小抗拉强度": {
                      "type": "number"
                    },
                    "屈强比": {
                      "type": "number"
                    },
                    "伸长率": {
                      "type": "number",
                      "description": "Unit: %"
                    },
                    "拉伸试样宽度": {
                      "type": "number",
                      "description": "Unit: mm"
                    },
                    "拉伸试样厚度": {
                      "type": "number",
                      "description": "Unit: mm"
                    },
                    "拉伸_拉伸试样直径": {
                      "type": "number",
                      "description": "Unit: mm"
                    },
                    "拉伸试样截面积": {
                      "type": "number",
                      "description": "Unit: mm2"
                    },
                    "拉伸试样形状及尺寸": {
                      "type": "string"
                    }
                  },
                  "additionalProperties": false
                },
                "硬度": {
                  "type": "object",
                  "properties": {
                    "油管硬度内平均值": {
                      "type": "number"
                    },
                    "油管硬度中平均值": {
                      "type": "number"
                    },
                    "油管硬度外平均值": {
                      "type": "number"
                    }
                  },
                  "additionalProperties": false
                }
              },
              "additionalProperties": false
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false,
      "required": [
        "融合不锈钢油井管生产各流程数据"
      ]
    },
    "schema_constraints": {
      "identifier": "融合不锈钢油井管生产各流程数据"
    }
  },
  {
    "template_id": "5712",
    "domain": "stainless-steel",
    "category": 229,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "性能硬度",
      "description": "硬度",
      "type": "object",
      "properties": {
        "硬度": {
          "type": "string"
        },
        "BG13Cr-110S硬度": {
          "type": "string"
        },
        "试批号": {
          "type": "string"
        },
        "炉号": {
          "type": "string"
        },
        "合同号": {
          "type": "string"
        },
        "性能判定结果": {
          "type": "string"
        },
        "性能判定异常原因": {
          "type": "string"
        },
        "牌号（钢级）": {
          "type": "string"
        },
        "取样位置": {
          "type": "string"
        },
        "外径": {
          "type": "number",
          "description": "Unit: mm"
        },
        "壁厚": {
          "type": "number",
          "description": "Unit: mm"
        },
        "油管I象限硬度内": {
          "type": "object",
          "properties": {
            "油管I象限硬度内1": {
              "type": "number"
            },
            "油管I象限硬度内2": {
              "type": "number"
            },
            "油管I象限硬度内3": {
              "type": "number"
            },
            "油管I象限硬度内平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管I象限硬度中": {
          "type": "object",
          "properties": {
            "油管I象限硬度中1": {
              "type": "number"
            },
            "油管I象限硬度中2": {
              "type": "number"
            },
            "油管I象限硬度中3": {
              "type": "number"
            },
            "油管I象限硬度中平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管I象限硬度外": {
          "type": "object",
          "properties": {
            "油管I象限硬度外1": {
              "type": "number"
            },
            "油管I象限硬度外2": {
              "type": "number"
            },
            "油管I象限硬度外3": {
              "type": "number"
            },
            "油管I象限硬度外平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管II象限硬度内": {
          "type": "object",
          "properties": {
            "油管II象限硬度内1": {
              "type": "number"
            },
            "油管II象限硬度内2": {
              "type": "number"
            },
            "油管II象限硬度内3": {
              "type": "number"
            },
            "油管II象限硬度内平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管II象限硬度中": {
          "type": "object",
          "properties": {
            "油管II象限硬度中1": {
              "type": "number"
            },
            "油管II象限硬度中2": {
              "type": "number"
            },
            "油管II象限硬度中3": {
              "type": "number"
            },
            "油管II象限硬度中平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管II象限硬度外": {
          "type": "object",
          "properties": {
            "油管II象限硬度外1": {
              "type": "number"
            },
            "油管II象限硬度外2": {
              "type": "number"
            },
            "油管II象限硬度外3": {
              "type": "number"
            },
            "油管II象限硬度外平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管III象限硬度内": {
          "type": "object",
          "properties": {
            "油管III象限硬度内1": {
              "type": "number"
            },
            "油管III象限硬度内2": {
              "type": "number"
            },
            "油管III象限硬度内3": {
              "type": "number"
            },
            "油管III象限硬度内平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管III象限硬度中": {
          "type": "object",
          "properties": {
            "油管III象限硬度中1": {
              "type": "number"
            },
            "油管III象限硬度中2": {
              "type": "number"
            },
            "油管III象限硬度中3": {
              "type": "number"
            },
            "油管III象限硬度中平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管III象限硬度外": {
          "type": "object",
          "properties": {
            "油管III象限硬度外1": {
              "type": "number"
            },
            "油管III象限硬度外2": {
              "type": "number"
            },
            "油管III象限硬度外3": {
              "type": "number"
            },
            "油管III象限硬度外平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管IV象限硬度内": {
          "type": "object",
          "properties": {
            "油管IV象限硬度内1": {
              "type": "number"
            },
            "油管IV象限硬度内2": {
              "type": "number"
            },
            "油管IV象限硬度内3": {
              "type": "number"
            },
            "油管IV象限硬度内平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管IV象限硬度中": {
          "type": "object",
          "properties": {
            "油管IV象限硬度中1": {
              "type": "number"
            },
            "油管IV象限硬度中2": {
              "type": "number"
            },
            "油管IV象限硬度中3": {
              "type": "number"
            },
            "油管IV象限硬度中平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管IV象限硬度外": {
          "type": "object",
          "properties": {
            "油管IV象限硬度外1": {
              "type": "number"
            },
            "油管IV象限硬度外2": {
              "type": "number"
            },
            "油管IV象限硬度外3": {
              "type": "number"
            },
            "油管IV象限硬度外平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管硬度平均值": {
          "type": "number"
        },
        "油井管硬度极差": {
          "type": "number"
        },
        "性能判定代码": {
          "type": "string"
        },
        "判定时间": {
          "type": "string"
        },
        "判定者": {
          "type": "string"
        },
        "试样号": {
          "type": "string"
        },
        "初检复验次数": {
          "type": "string"
        },
        "试验备用组合主键": {
          "type": "string"
        },
        "试验委托时间": {
          "type": "string"
        },
        "出钢记号": {
          "type": "string"
        },
        "材质号": {
          "type": "string"
        },
        "材质正文": {
          "type": "string"
        },
        "牌号标准": {
          "type": "string"
        },
        "用户标准代码": {
          "type": "string"
        },
        "用户标准": {
          "type": "string"
        },
        "试验标准代码": {
          "type": "string"
        },
        "试验标准": {
          "type": "string"
        },
        "试验类型代码": {
          "type": "string"
        },
        "试验类型名称": {
          "type": "string"
        },
        "取样位置代码": {
          "type": "string"
        },
        "试验温度代码": {
          "type": "string"
        },
        "试验温度": {
          "type": "string"
        },
        "试验时间": {
          "type": "string"
        },
        "试验班次": {
          "type": "string"
        },
        "试验班别": {
          "type": "string"
        },
        "试验者": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "硬度",
        "BG13Cr-110S硬度"
      ]
    },
    "schema_constraints": {
      "identifier": "u"
    }
  },
  {
    "template_id": "5720",
    "domain": "stainless-steel",
    "category": 228,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "电化学测试数据",
      "description": "本数据集包含了 15Cr 双相不锈钢在多种处理工艺下，于不同温度梯度、不同氯离子浓度水平等复杂工况条件中，其腐蚀速率随时间动态变化的详细数据，数据总量高达约十万条。通过对不同处理工艺、温度、氯离子浓度等变量与腐蚀速率随时间变化关系的分析，能够揭示该材料在复杂环境中的腐蚀规律，明确各因素对腐蚀行为的影响权重和交互作用，更精准地把握材料的耐腐蚀特性本质，为 15Cr 双相不锈钢在工程实践中的合理选用、工艺优化以及服役寿命评估提供科学依据，为全面分析 15Cr 双相不锈钢的腐蚀行为提供了丰富且系统的基础数据支撑。",
      "type": "object",
      "properties": {
        "钢铁材料牌号": {
          "type": "string"
        },
        "化学成分": {
          "type": "object",
          "properties": {
            "含量单位": {
              "type": "string"
            },
            "C": {
              "type": "string"
            },
            "Mn": {
              "type": "string"
            },
            "Si": {
              "type": "string"
            },
            "Cr": {
              "type": "string"
            },
            "Ni": {
              "type": "string"
            },
            "Mo": {
              "type": "string"
            },
            "V": {
              "type": "string"
            },
            "Nb": {
              "type": "string"
            },
            "Ti": {
              "type": "string"
            },
            "Fe": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "处理工艺及测试条件": {
          "type": "object",
          "properties": {
            "电流值": {
              "type": "number",
              "description": "Unit: A"
            },
            "氯离子浓度": {
              "type": "number",
              "description": "Unit: mg/L"
            },
            "测试温度": {
              "type": "number",
              "description": "Unit: ℃"
            }
          },
          "additionalProperties": false
        },
        "测试时间": {
          "type": "number",
          "description": "Unit: h"
        },
        "腐蚀速率": {
          "type": "number",
          "description": "Unit: mm/a"
        }
      },
      "additionalProperties": false,
      "required": [
        "钢铁材料牌号"
      ]
    },
    "schema_constraints": {
      "identifier": "钢铁材料牌号"
    }
  },
  {
    "template_id": "5736",
    "domain": "stainless-steel",
    "category": 234,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "不锈钢标准成分及力学性能",
      "description": "关于标准的不锈钢牌号及其在固溶状态下的力学性能，用于构建不锈钢手册",
      "type": "object",
      "properties": {
        "不锈钢牌号": {
          "type": "string"
        },
        "组织类型": {
          "type": "string"
        },
        "C范围/%": {
          "type": "array",
          "prefixItems": [
            {
              "type": "number"
            },
            {
              "type": "number"
            }
          ],
          "items": false,
          "minItems": 2,
          "description": "Numeric interval"
        },
        "C/%": {
          "type": "number"
        },
        "Si范围/%": {
          "type": "array",
          "prefixItems": [
            {
              "type": "number"
            },
            {
              "type": "number"
            }
          ],
          "items": false,
          "minItems": 2,
          "description": "Numeric interval"
        },
        "Si/%": {
          "type": "number"
        },
        "Mn范围/%": {
          "type": "array",
          "prefixItems": [
            {
              "type": "number"
            },
            {
              "type": "number"
            }
          ],
          "items": false,
          "minItems": 2,
          "description": "Numeric interval"
        },
        "Mn/%": {
          "type": "number"
        },
        "P/%": {
          "type": "number"
        },
        "S/%": {
          "type": "number"
        },
        "Ni范围/%": {
          "type": "array",
          "prefixItems": [
            {
              "type": "number"
            },
            {
              "type": "number"
            }
          ],
          "items": false,
          "minItems": 2,
          "description": "Numeric interval"
        },
        "Ni/%": {
          "type": "number"
        },
        "Cr范围/%": {
          "type": "array",
          "prefixItems": [
            {
              "type": "number"
            },
            {
              "type": "number"
            }
          ],
          "items": false,
          "minItems": 2,
          "description": "Numeric interval"
        },
        "Cr/%": {
          "type": "number"
        },
        "Mo范围/%": {
          "type": "array",
          "prefixItems": [
            {
              "type": "number"
            },
            {
              "type": "number"
            }
          ],
          "items": false,
          "minItems": 2,
          "description": "Numeric interval"
        },
        "Mo/%": {
          "type": "number"
        },
        "Cu范围/%": {
          "type": "array",
          "prefixItems": [
            {
              "type": "number"
            },
            {
              "type": "number"
            }
          ],
          "items": false,
          "minItems": 2,
          "description": "Numeric interval"
        },
        "Cu/%": {
          "type": "number"
        },
        "N范围/%": {
          "type": "array",
          "prefixItems": [
            {
              "type": "number"
            },
            {
              "type": "number"
            }
          ],
          "items": false,
          "minItems": 2,
          "description": "Numeric interval"
        },
        "N/%": {
          "type": "number"
        },
        "其他元素": {
          "type": "string"
        },
        "试样状态": {
          "type": "string"
        },
        "热处理方式": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "热处理流程": {
                "type": "string"
              },
              "固溶温度/℃": {
                "type": "number"
              },
              "淬火温度/℃": {
                "type": "number"
              },
              "淬火冷却方式": {
                "type": "string"
              },
              "回火温度/℃": {
                "type": "number"
              },
              "回火保温时间/h": {
                "type": "number"
              },
              "时效温度/℃": {
                "type": "string"
              },
              "时效时间/h": {
                "type": "number"
              },
              "退火温度/℃": {
                "type": "number"
              },
              "其他热处理工艺参数": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        },
        "不锈钢力学性能": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "拉伸强度/MPa": {
                "type": "number"
              },
              "拉伸强度/Ksi": {
                "type": "number"
              },
              "抗拉强度/MPa": {
                "type": "number"
              },
              "抗拉强度/Ksi": {
                "type": "number"
              },
              "伸长率/%": {
                "type": "number"
              },
              "收缩率/%": {
                "type": "number"
              },
              "维氏硬度-HV": {
                "type": "number"
              },
              "布氏硬度-HB": {
                "type": "number"
              },
              "洛氏硬度-HRA": {
                "type": "number"
              },
              "洛氏硬度-HRB": {
                "type": "number"
              },
              "洛氏硬度-HRC": {
                "type": "number"
              }
            },
            "additionalProperties": false
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "不锈钢牌号"
      ]
    },
    "schema_constraints": {
      "identifier": "不锈钢牌号"
    }
  },
  {
    "template_id": "5738",
    "domain": "stainless-steel",
    "category": 234,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "不锈钢成分和力学性能",
      "description": "包含不锈钢牌号、成分、热处理方式和力学性能等。",
      "type": "object",
      "properties": {
        "不锈钢牌号": {
          "type": "string"
        },
        "成分": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "C": {
                "type": "number",
                "description": "Unit: %"
              },
              "C范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              },
              "Ni": {
                "type": "number",
                "description": "Unit: %"
              },
              "Ni范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              },
              "Mn": {
                "type": "number",
                "description": "Unit: %"
              },
              "Mn范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              },
              "Mo": {
                "type": "number",
                "description": "Unit: %"
              },
              "Mo范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              },
              "Cr": {
                "type": "number",
                "description": "Unit: %"
              },
              "Cr范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              },
              "N": {
                "type": "number",
                "description": "Unit: %"
              },
              "N范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              },
              "S": {
                "type": "number",
                "description": "Unit: %"
              },
              "S范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              },
              "P": {
                "type": "number",
                "description": "Unit: %"
              },
              "P范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              },
              "Si": {
                "type": "number",
                "description": "Unit: %"
              },
              "Si范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              },
              "Cu": {
                "type": "number",
                "description": "Unit: %"
              },
              "Cu范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval (%)"
              }
            },
            "additionalProperties": false
          }
        },
        "试样状态及热处理方式": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "试样形状": {
                "type": "string"
              },
              "热处理方式": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        },
        "力学性能": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "断面收缩率": {
                "type": "number",
                "description": "Unit: %"
              },
              "断后伸长率": {
                "type": "number",
                "description": "Unit: %"
              },
              "屈服强度": {
                "type": "number",
                "description": "Unit: MPa"
              },
              "抗拉强度": {
                "type": "number",
                "description": "Unit: MPa"
              },
              "布氏硬度": {
                "type": "string"
              },
              "洛氏硬度": {
                "type": "string"
              },
              "维氏硬度": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {
      "identifier": "不锈钢牌号"
    }
  },
  {
    "template_id": "5746",
    "domain": "stainless-steel",
    "category": 229,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "性能-硬度",
      "description": "BG13Cr-110S硬度",
      "type": "object",
      "properties": {
        "BG13Cr-110S硬度": {
          "type": "string"
        },
        "试批号": {
          "type": "string"
        },
        "炉号": {
          "type": "string"
        },
        "合同号": {
          "type": "string"
        },
        "性能判定结果": {
          "type": "string"
        },
        "性能判定异常原因": {
          "type": "string"
        },
        "牌号（钢级）": {
          "type": "string"
        },
        "取样位置": {
          "type": "string"
        },
        "油管I象限硬度内": {
          "type": "object",
          "properties": {
            "油管I象限硬度内1": {
              "type": "number"
            },
            "油管I象限硬度内2": {
              "type": "number"
            },
            "油管I象限硬度内3": {
              "type": "number"
            },
            "油管I象限硬度内平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管I象限硬度中": {
          "type": "object",
          "properties": {
            "油管I象限硬度中1": {
              "type": "number"
            },
            "油管I象限硬度中2": {
              "type": "number"
            },
            "油管I象限硬度中3": {
              "type": "number"
            },
            "油管I象限硬度中平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管I象限硬度外": {
          "type": "object",
          "properties": {
            "油管I象限硬度外1": {
              "type": "number"
            },
            "油管I象限硬度外2": {
              "type": "number"
            },
            "油管I象限硬度外3": {
              "type": "number"
            },
            "油管I象限硬度外平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管II象限硬度内": {
          "type": "object",
          "properties": {
            "油管II象限硬度内1": {
              "type": "number"
            },
            "油管II象限硬度内2": {
              "type": "number"
            },
            "油管II象限硬度内3": {
              "type": "number"
            },
            "油管II象限硬度内平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管II象限硬度中": {
          "type": "object",
          "properties": {
            "油管II象限硬度中1": {
              "type": "number"
            },
            "油管II象限硬度中2": {
              "type": "number"
            },
            "油管II象限硬度中3": {
              "type": "number"
            },
            "油管II象限硬度中平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管II象限硬度外": {
          "type": "object",
          "properties": {
            "油管II象限硬度外1": {
              "type": "number"
            },
            "油管II象限硬度外2": {
              "type": "number"
            },
            "油管II象限硬度外3": {
              "type": "number"
            },
            "油管II象限硬度外平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管III象限硬度内": {
          "type": "object",
          "properties": {
            "油管III象限硬度内1": {
              "type": "number"
            },
            "油管III象限硬度内2": {
              "type": "number"
            },
            "油管III象限硬度内3": {
              "type": "number"
            },
            "油管III象限硬度内平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管III象限硬度中": {
          "type": "object",
          "properties": {
            "油管III象限硬度中1": {
              "type": "number"
            },
            "油管III象限硬度中2": {
              "type": "number"
            },
            "油管III象限硬度中3": {
              "type": "number"
            },
            "油管III象限硬度中平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管III象限硬度外": {
          "type": "object",
          "properties": {
            "油管III象限硬度外1": {
              "type": "number"
            },
            "油管III象限硬度外2": {
              "type": "number"
            },
            "油管III象限硬度外3": {
              "type": "number"
            },
            "油管III象限硬度外平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管IV象限硬度内": {
          "type": "object",
          "properties": {
            "油管IV象限硬度内1": {
              "type": "number"
            },
            "油管IV象限硬度内2": {
              "type": "number"
            },
            "油管IV象限硬度内3": {
              "type": "number"
            },
            "油管IV象限硬度内平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管IV象限硬度中": {
          "type": "object",
          "properties": {
            "油管IV象限硬度中1": {
              "type": "number"
            },
            "油管IV象限硬度中2": {
              "type": "number"
            },
            "油管IV象限硬度中3": {
              "type": "number"
            },
            "油管IV象限硬度中平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管IV象限硬度外": {
          "type": "object",
          "properties": {
            "油管IV象限硬度外1": {
              "type": "number"
            },
            "油管IV象限硬度外2": {
              "type": "number"
            },
            "油管IV象限硬度外3": {
              "type": "number"
            },
            "油管IV象限硬度外平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "油管硬度平均值": {
          "type": "number"
        },
        "油井管硬度极差": {
          "type": "number"
        },
        "性能判定代码": {
          "type": "string"
        },
        "判定时间": {
          "type": "string"
        },
        "判定者": {
          "type": "string"
        },
        "试样号": {
          "type": "string"
        },
        "初检复验次数": {
          "type": "string"
        },
        "试验备用组合主键": {
          "type": "string"
        },
        "试验委托时间": {
          "type": "string"
        },
        "出钢记号": {
          "type": "string"
        },
        "材质号": {
          "type": "string"
        },
        "材质正文": {
          "type": "string"
        },
        "牌号标准": {
          "type": "string"
        },
        "用户标准代码": {
          "type": "string"
        },
        "用户标准": {
          "type": "string"
        },
        "试验标准代码": {
          "type": "string"
        },
        "试验标准": {
          "type": "string"
        },
        "试验类型代码": {
          "type": "string"
        },
        "试验类型名称": {
          "type": "string"
        },
        "取样位置代码": {
          "type": "string"
        },
        "试验温度代码": {
          "type": "string"
        },
        "试验温度": {
          "type": "string"
        },
        "试验时间": {
          "type": "string"
        },
        "试验班次": {
          "type": "string"
        },
        "试验班别": {
          "type": "string"
        },
        "试验者": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "BG13Cr-110S硬度"
      ]
    },
    "schema_constraints": {
      "identifier": "BG13Cr-110S硬度"
    }
  },
  {
    "template_id": "5753",
    "domain": "stainless-steel",
    "category": 229,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "冲击性能-不锈钢数据库",
      "description": "BG13Cr-110S冲击",
      "type": "object",
      "properties": {
        "试批号": {
          "type": "string"
        },
        "炉号": {
          "type": "string"
        },
        "试样号": {
          "type": "string"
        },
        "合同号": {
          "type": "string"
        },
        "性能判定结果": {
          "type": "string"
        },
        "材质正文": {
          "type": "string"
        },
        "牌号（钢级）": {
          "type": "string"
        },
        "外径": {
          "type": "number"
        },
        "壁厚": {
          "type": "number"
        },
        "冲击功": {
          "type": "object",
          "properties": {
            "冲击功1": {
              "type": "number"
            },
            "冲击功2": {
              "type": "number"
            },
            "冲击功3": {
              "type": "number"
            },
            "冲击功平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "初检复验次数": {
          "type": "number"
        },
        "试验备用组合主键": {
          "type": "string"
        },
        "试验委托时间": {
          "type": "string"
        },
        "试验委托接收时间": {
          "type": "string"
        },
        "出钢记号": {
          "type": "string"
        },
        "材质号": {
          "type": "number"
        },
        "牌号标准": {
          "type": "string"
        },
        "用户标准代码": {
          "type": "string"
        },
        "用户标准": {
          "type": "string"
        },
        "试验标准代码": {
          "type": "string"
        },
        "试验标准": {
          "type": "string"
        },
        "试验类型代码": {
          "type": "string"
        },
        "试验类型名称": {
          "type": "string"
        },
        "取样位置代码": {
          "type": "string"
        },
        "取样位置": {
          "type": "string"
        },
        "试验温度代码": {
          "type": "string"
        },
        "试验温度": {
          "type": "string"
        },
        "试验方向代码": {
          "type": "string"
        },
        "试验方向": {
          "type": "string"
        },
        "冲击试样形状代码": {
          "type": "string"
        },
        "冲击试样形状说明": {
          "type": "string"
        },
        "试验时间": {
          "type": "string"
        },
        "试验者": {
          "type": "string"
        },
        "试验班次": {
          "type": "string"
        },
        "试验班别": {
          "type": "string"
        },
        "剪切断面率": {
          "type": "object",
          "properties": {
            "剪切断面率1": {
              "type": "number"
            },
            "剪切断面率2": {
              "type": "number"
            },
            "剪切断面率3": {
              "type": "number"
            },
            "剪切断面率平均值": {
              "type": "number"
            }
          },
          "additionalProperties": false
        },
        "性能判定代码": {
          "type": "string"
        },
        "性能判定异常原因": {
          "type": "string"
        },
        "判定者": {
          "type": "string"
        },
        "判定时间": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "试批号"
      ]
    },
    "schema_constraints": {
      "identifier": "试批号"
    }
  },
  {
    "template_id": "5764",
    "domain": "stainless-steel",
    "category": 217,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "科技文献-不锈钢耐点蚀性能实验数据",
      "description": "数据来源于已发表的论文，主要描述不锈钢在不同环境中的耐点蚀性能。",
      "type": "object",
      "properties": {
        "数据编号：": {
          "type": "string"
        },
        "材料信息": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "牌号": {
                "type": "string"
              },
              "材料名称": {
                "type": "string"
              },
              "加工工艺流程": {
                "type": "array",
                "items": {
                  "type": "string",
                  "format": "uri-reference",
                  "description": "Image reference"
                }
              },
              "固溶温度（℃）": {
                "type": "string"
              },
              "组织结构": {
                "type": "string"
              },
              "产品形态": {
                "type": "string"
              },
              "表面制备": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        },
        "元素含量": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "C（wt%）": {
                "type": "string"
              },
              "Si（wt%）": {
                "type": "string"
              },
              "Mn（wt%）": {
                "type": "string"
              },
              "P（wt%）": {
                "type": "string"
              },
              "S（wt%）": {
                "type": "string"
              },
              "Cr（wt%）": {
                "type": "string"
              },
              "Ni（wt%）": {
                "type": "string"
              },
              "Mo（wt%）": {
                "type": "string"
              },
              "Cu（wt%）": {
                "type": "string"
              },
              "N（wt%）": {
                "type": "string"
              },
              "Nb（wt%）": {
                "type": "string"
              },
              "Ti（wt%）": {
                "type": "string"
              },
              "Al（wt%）": {
                "type": "string"
              },
              "W（wt%）": {
                "type": "string"
              },
              "Ce（wt%）": {
                "type": "string"
              },
              "Fe（wt%）": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        },
        "材料性能": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "屈服强度（MPa）": {
                "type": "string"
              },
              "抗拉强度（wt%）": {
                "type": "string"
              },
              "硬度": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        },
        "实验参量——测试方法": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "方法名称": {
                "type": "string"
              },
              "参考标准": {
                "type": "string"
              },
              "仪器参数": {
                "type": "string"
              },
              "除氧程序": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        },
        "实验参量——试样表征": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "取样程序及位置": {
                "type": "string"
              },
              "试样尺寸": {
                "type": "string"
              },
              "试样取向": {
                "type": "string"
              },
              "表面粗糙度": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        },
        "实验参量——溶液环境": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "溶液成分——NaCl（wt%）": {
                "type": "string"
              },
              "溶液成分——FeCl3（wt%）": {
                "type": "string"
              },
              "溶液成分——H2SO4（mol/L）": {
                "type": "string"
              },
              "溶液成分——HCl（mol/L）": {
                "type": "string"
              },
              "溶液成分——H3PO4（mol/L）": {
                "type": "string"
              },
              "溶液成分——CuCl2（wt%）": {
                "type": "string"
              },
              "溶液体积（mL）": {
                "type": "string"
              },
              "O2含量（ppm）": {
                "type": "string"
              },
              "溶液pH": {
                "type": "string"
              },
              "流速": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        },
        "实验条件": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "实验温度（℃）": {
                "type": "string"
              },
              "实验周期（h）": {
                "type": "string"
              },
              "扫描速度（mV/min）": {
                "type": "string"
              },
              "气体压力（MPa）": {
                "type": "string"
              }
            },
            "additionalProperties": false
          }
        },
        "结果表征": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "点蚀速率（mm/a）": {
                "type": "string"
              },
              "点蚀电位Eb（V）": {
                "type": "string"
              },
              "再钝化电位Ep（V）": {
                "type": "string"
              },
              "最大蚀坑深度（mm）": {
                "type": "string"
              },
              "蚀坑密度（N/cm^2）": {
                "type": "string"
              },
              "临界点蚀温度（CPT）": {
                "type": "string"
              },
              "腐蚀形貌图": {
                "type": "array",
                "items": {
                  "type": "string",
                  "format": "uri-reference",
                  "description": "Image reference"
                }
              },
              "腐蚀产物表征": {
                "type": "array",
                "items": {
                  "type": "string",
                  "format": "uri-reference",
                  "description": "Image reference"
                }
              }
            },
            "additionalProperties": false
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "数据编号："
      ]
    },
    "schema_constraints": {
      "identifier": "不锈钢点蚀数据编号"
    }
  },
  {
    "template_id": "5768",
    "domain": "stainless-steel",
    "category": 217,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "不锈钢硫化物应力腐蚀开裂数据模版",
      "description": "不锈钢硫化物应力腐蚀开裂数据模版",
      "type": "object",
      "properties": {
        "牌号Type": {
          "type": "string"
        },
        "成分  Component": {
          "type": "object",
          "properties": {
            "Cr": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Ni": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Mo": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "C": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "S": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "P": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "N": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Cu": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Nb": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "V": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Ti": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Al": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Mn": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Si": {
              "type": "number",
              "description": "Unit: wt.%"
            }
          },
          "additionalProperties": false
        },
        "制备加工工艺 ": {
          "type": "string"
        },
        "组织 Metallographic Structure": {
          "type": "object",
          "properties": {
            "马氏体": {
              "type": "string"
            },
            "奥氏体": {
              "type": "string"
            },
            "铁素体": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "钢级 Steel Grade": {
          "type": "number",
          "description": "Unit: ksi"
        },
        "取样信息 Sample Information": {
          "type": "string",
          "enum": [
            " 钢锭  ingot",
            "油管 tube",
            "套管 casing"
          ]
        },
        "实验方法 Test Method": {
          "type": "object",
          "properties": {
            "具体方法 Detailed Method": {
              "type": "string",
              "enum": [
                "单轴拉伸法 Uniaxial  Tensile Test",
                "C环法 C-ring Test",
                "弯梁试样法 Bent-Beam Test",
                "慢应变速率拉伸法 Slow strain rate tensile test",
                "双悬臂梁法  Double Cantilever Beam Test"
              ]
            },
            "实验周期": {
              "type": "number",
              "description": "Unit:  h"
            },
            " 施加应力": {
              "type": "number",
              "description": "Unit: MPa"
            },
            "应变速率": {
              "type": "number",
              "description": "Unit: 1/s"
            }
          },
          "additionalProperties": false
        },
        "实验温度 Temperature": {
          "type": "number",
          "description": "Unit: ℃"
        },
        "实验环境 Test environment": {
          "type": "object",
          "properties": {
            "实验溶液 Solution": {
              "type": "string",
              "enum": [
                "Nace TM0177 solution A",
                " Nace TM0177 solution B",
                " Nace TM0177  solution C",
                " Nace TM0177 solution D",
                "人工海水 Artificial sea water",
                "3.5% NaCl",
                "模拟工况 Simulated condition  "
              ]
            },
            "硫化氢分压 H2S  partial pressure": {
              "type": "number",
              "description": "Unit: MPa"
            },
            "原位pH值 In situ-pH": {
              "type": "number",
              "description": "Unit:  "
            },
            "二氧化碳分压 CO2 partial pressure": {
              "type": "number",
              "description": "Unit:  MPa"
            },
            "Buffer类型": {
              "type": "string"
            },
            " Buffer含量": {
              "type": "number",
              "description": "Unit: g/L"
            },
            "氯离子浓度 Chloride concentration": {
              "type": "number",
              "description": "Unit: ppm"
            }
          },
          "additionalProperties": false
        },
        "实验结果 Result": {
          "type": "object",
          "properties": {
            "是否开裂 Crack or not": {
              "type": "string",
              "enum": [
                "  是 yes",
                "否 no"
              ]
            },
            "开裂时的时长 Time to failure": {
              "type": "number",
              "description": "Unit: h"
            },
            " 硫化物应力腐蚀开裂敏感性 Sensitivity to SSC": {
              "type": "number",
              "description": "Unit: %"
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false,
      "required": [
        "牌号Type"
      ]
    },
    "schema_constraints": {
      "identifier": "牌号Type"
    }
  },
  {
    "template_id": "5769",
    "domain": "stainless-steel",
    "category": 206,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "不锈钢硫化物应力腐蚀开裂",
      "description": "不锈钢硫化物应力腐蚀开裂",
      "type": "object",
      "properties": {
        "DOI": {
          "type": "string"
        },
        "牌号 Type": {
          "type": "string"
        },
        "成分  Component": {
          "type": "object",
          "properties": {
            "Cr": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Ni": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Mo": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "C": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "S": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "P": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "N": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Cu": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Nb": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "V": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Ti": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Al": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Mn": {
              "type": "number",
              "description": "Unit: wt.%"
            },
            "Si": {
              "type": "number",
              "description": "Unit: wt.%"
            }
          },
          "additionalProperties": false
        },
        "制备加工工艺 ": {
          "type": "string"
        },
        "组织 Metallographic Structure": {
          "type": "object",
          "properties": {
            "马氏体": {
              "type": "string"
            },
            "奥氏体": {
              "type": "string"
            },
            "铁素体": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "钢级 Steel Grade": {
          "type": "number",
          "description": "Unit: ksi"
        },
        "取样信息 Sample Information": {
          "type": "string",
          "enum": [
            " 钢锭  ingot",
            "油管 tube",
            "套管 casing"
          ]
        },
        "实验方法 Test Method": {
          "type": "object",
          "properties": {
            "具体方法 Detailed Method": {
              "type": "string",
              "enum": [
                "单轴拉伸法 Uniaxial  Tensile Test",
                "C环法 C-ring Test",
                "弯梁试样法 Bent-Beam Test",
                "慢应变速率拉伸法 Slow strain rate tensile test",
                "双悬臂梁法  Double Cantilever Beam Test"
              ]
            },
            "实验周期": {
              "type": "number",
              "description": "Unit:  h"
            },
            " 施加应力": {
              "type": "number",
              "description": "Unit: MPa"
            },
            "应变速率": {
              "type": "number",
              "description": "Unit: 1/s"
            }
          },
          "additionalProperties": false
        },
        "实验温度 Temperature": {
          "type": "number",
          "description": "Unit: ℃"
        },
        "实验环境 Test environment": {
          "type": "object",
          "properties": {
            "实验溶液 Solution": {
              "type": "string",
              "enum": [
                "Nace TM0177 solution A",
                " Nace TM0177 solution B",
                " Nace TM0177  solution C",
                " Nace TM0177 solution D",
                "人工海水 Artificial sea water",
                "3.5% NaCl",
                "模拟工况 Simulated condition  "
              ]
            },
            "硫化氢分压 H2S  partial pressure": {
              "type": "number",
              "description": "Unit: MPa"
            },
            "原位pH值 In situ-pH": {
              "type": "number",
              "description": "Unit:  "
            },
            "二氧化碳分压 CO2 partial pressure": {
              "type": "number",
              "description": "Unit:  MPa"
            },
            "Buffer类型": {
              "type": "string"
            },
            " Buffer含量": {
              "type": "number",
              "description": "Unit: g/L"
            },
            "氯离子浓度 Chloride concentration": {
              "type": "number",
              "description": "Unit: ppm"
            }
          },
          "additionalProperties": false
        },
        "实验结果 Result": {
          "type": "object",
          "properties": {
            "是否开裂 Crack or not": {
              "type": "string",
              "enum": [
                "  是 yes",
                "否 no"
              ]
            },
            "开裂时的时长 Time to failure": {
              "type": "number",
              "description": "Unit: h"
            },
            " 硫化物应力腐蚀开裂敏感性 Sensitivity to SSC": {
              "type": "number",
              "description": "Unit: %"
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false,
      "required": [
        "DOI"
      ]
    },
    "schema_constraints": {
      "identifier": "DOI"
    }
  },
  {
    "template_id": "6188",
    "domain": "stainless-steel",
    "category": null,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "15Cr双相不锈钢氯化物环境点蚀试验",
      "description": "记录15Cr双相不锈钢在含氯溶液中的循环动电位极化试验。每条记录对应一组试验条件，测量表按重复编号记录点蚀电位和可判定的再钝化电位，并可附极化曲线和腐蚀形貌图。",
      "type": "object",
      "properties": {
        "试验编号": {
          "type": "string"
        },
        "材料信息": {
          "type": "object",
          "properties": {
            "不锈钢牌号": {
              "type": "string"
            },
            "热处理状态": {
              "type": "string"
            },
            "表面制备": {
              "type": "string"
            }
          },
          "additionalProperties": false,
          "required": [
            "不锈钢牌号"
          ]
        },
        "试验条件": {
          "type": "object",
          "properties": {
            "溶液组成": {
              "type": "string"
            },
            "氯离子浓度": {
              "type": "number",
              "description": "Unit: mg/L"
            },
            "测试温度": {
              "type": "number",
              "description": "Unit: ℃"
            },
            "溶液pH": {
              "type": "number"
            },
            "参比电极": {
              "type": "string"
            },
            "扫描速度": {
              "type": "number",
              "description": "Unit: mV/min"
            }
          },
          "additionalProperties": false,
          "required": [
            "溶液组成",
            "氯离子浓度",
            "测试温度",
            "参比电极"
          ]
        },
        "点蚀测量": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "重复编号": {
                "type": "string"
              },
              "点蚀电位": {
                "type": "number",
                "description": "Unit: mV"
              },
              "再钝化电位": {
                "type": "number",
                "description": "Unit: mV"
              },
              "极化曲线": {
                "type": "array",
                "items": {
                  "type": "string",
                  "format": "uri-reference",
                  "description": "Image reference"
                }
              },
              "腐蚀形貌图": {
                "type": "array",
                "items": {
                  "type": "string",
                  "format": "uri-reference",
                  "description": "Image reference"
                }
              }
            },
            "additionalProperties": false,
            "required": [
              "重复编号"
            ]
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "试验编号",
        "材料信息",
        "试验条件",
        "点蚀测量"
      ]
    },
    "schema_constraints": {
      "identifier": "试验编号"
    }
  },
  {
    "template_id": "4123",
    "domain": "organic-polymer",
    "category": 145,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "聚合物原料-加工-结构-性能数据库",
      "description": "此模板用于构建聚合物原料，加工，结构和性能数据库",
      "type": "object",
      "properties": {
        "高分子材料体系名称": {
          "type": "string"
        },
        "原料信息": {
          "type": "object",
          "properties": {
            "编号": {
              "type": "string"
            },
            "原料简称": {
              "type": "string"
            },
            "生产公司": {
              "type": "string"
            },
            "牌号": {
              "type": "string"
            },
            "数均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "重均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "分子量分布": {
              "type": "string"
            },
            "熔体指数": {
              "type": "number",
              "description": "Unit: g/10min"
            },
            "密度": {
              "type": "number",
              "description": "Unit: g/cm3"
            },
            "组分": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "序号": {
                    "type": "string"
                  },
                  "组分名称": {
                    "type": "string"
                  },
                  "简称（英文）": {
                    "type": "string"
                  },
                  "组分含量": {
                    "type": "string"
                  },
                  "其它信息": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "备注": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "加工成型工艺": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "模压成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "预热温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "模压时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "模压温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "模压压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "冷却温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "冷却时间 ": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出造粒成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "螺杆速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "牵引速度": {
                        "type": "number",
                        "description": "Unit: cm/s"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "注射成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "注射速率": {
                        "type": "string"
                      },
                      "注射压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "模具温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "喷嘴温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "保压压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "保压时间": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "冷却时间": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出流延成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊转动速率": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "流延辊转速 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出流延双轴拉伸成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "拉伸预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "拉伸速度": {
                        "type": "number",
                        "description": "Unit: mm/s"
                      },
                      "应变速率": {
                        "type": "string"
                      },
                      "MD拉伸比": {
                        "type": "string"
                      },
                      "TD拉伸比": {
                        "type": "string"
                      },
                      "拉伸温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "双轴拉伸方式": {
                        "type": "string"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出流延单轴拉伸成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "拉伸预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "拉伸速度": {
                        "type": "number",
                        "description": "Unit: mm/s"
                      },
                      "应变速率": {
                        "type": "string"
                      },
                      "拉伸比": {
                        "type": "string"
                      },
                      "拉伸温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火时间 ": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出吹膜成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "吹胀比": {
                        "type": "string"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "模压成型"
                ]
              },
              {
                "required": [
                  "挤出造粒成型"
                ]
              },
              {
                "required": [
                  "注射成型"
                ]
              },
              {
                "required": [
                  "挤出流延成型"
                ]
              },
              {
                "required": [
                  "挤出流延双轴拉伸成型"
                ]
              },
              {
                "required": [
                  "挤出流延单轴拉伸成型"
                ]
              },
              {
                "required": [
                  "挤出吹膜成型"
                ]
              }
            ]
          }
        },
        "微观结构表征": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "光学显微镜（OM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的光学显微镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的光学显微镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "扫描电镜（SEM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的扫描电镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的扫描电镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "透射电镜（TEM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的透射电镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的透射电镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "原子力显微镜（AFM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的原子力显微镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的原子力显微镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  }
                },
                "additionalProperties": false
              },
              "红外光谱（IR）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "红外光谱图": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "其它红外光谱数据": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  }
                },
                "additionalProperties": false
              },
              "宽角X射线衍射或散射（WAXD）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "结晶度": {
                          "type": "string"
                        },
                        "晶体取向度": {
                          "type": "string"
                        },
                        "晶面间距": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "晶型的相对含量": {
                          "type": "string"
                        },
                        "晶面峰强度": {
                          "type": "string"
                        },
                        "结晶速率": {
                          "type": "number",
                          "description": "Unit: /s"
                        },
                        "二维WAXD图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "一维WAXD图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维WAXD图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "一维WAXD图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "结晶动力学数据集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "小角X射线衍射或散射（SAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "长周期": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "片晶厚度": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "片晶取向度": {
                          "type": "string"
                        },
                        "纤维状晶长度": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "二维SAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "一维SAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维SAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "一维SAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "结晶动力学数据集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "超小角X射线衍射或散射（USAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "周期结构长周期 ": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "周期结构取向度 ": {
                          "type": "string"
                        },
                        "纤维状晶长度": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "二维USAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维USAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "小角中子散射（SANS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "分子链尺寸": {
                          "type": "number",
                          "description": "Unit: 埃"
                        },
                        "二维SANS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维SANS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "光学显微镜（OM）"
                ]
              },
              {
                "required": [
                  "扫描电镜（SEM）"
                ]
              },
              {
                "required": [
                  "透射电镜（TEM）"
                ]
              },
              {
                "required": [
                  "原子力显微镜（AFM）"
                ]
              },
              {
                "required": [
                  "红外光谱（IR）"
                ]
              },
              {
                "required": [
                  "宽角X射线衍射或散射（WAXD）"
                ]
              },
              {
                "required": [
                  "小角X射线衍射或散射（SAXS）"
                ]
              },
              {
                "required": [
                  "超小角X射线衍射或散射（USAXS）"
                ]
              },
              {
                "required": [
                  "小角中子散射（SANS）"
                ]
              }
            ]
          }
        },
        "性能测试": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "力学性能": {
                "type": "object",
                "properties": {
                  "拉伸性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "拉伸强度": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "屈服强度": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "弹性模量": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "断裂伸长率": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (%)"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "动态力学性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "储能模量": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "损耗模量": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "损耗因子": {
                              "type": "string"
                            },
                            "动态力学热分析（DMA）图片": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "Image reference"
                              }
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "弯曲性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "弯曲强度": {
                            "type": "string"
                          },
                          "弯曲模量": {
                            "type": "string"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "冲击性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "冲击强度": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval"
                          },
                          "单位": {
                            "type": "string"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "热性能": {
                "type": "object",
                "properties": {
                  "差示扫描量热仪（DSC）": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "玻璃化转变温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "记忆效应熔融温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "结晶温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "熔融温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "粘流温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "结晶度": {
                              "type": "string"
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "导热测试仪": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "热导率": {
                            "type": "number",
                            "description": "Unit: W/(m.k)"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "热变形温度测试仪": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "热变形温度": {
                            "type": "string"
                          },
                          "维卡软化点": {
                            "type": "string"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "流变性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "剪切储能模量": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "剪切损耗模量": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "熔体黏度": {
                          "type": "number",
                          "description": "Unit: Pa·s"
                        },
                        "流变数据图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "光学性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "透明度": {
                          "type": "string"
                        },
                        "雾度": {
                          "type": "string"
                        },
                        "光泽度": {
                          "type": "string"
                        },
                        "折射率": {
                          "type": "string"
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "电性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "电导率": {
                          "type": "number",
                          "description": "Unit: S/m"
                        },
                        "体积电阻率": {
                          "type": "number",
                          "description": "Unit: Ωm"
                        },
                        "表面电阻率": {
                          "type": "number",
                          "description": "Unit: Ω"
                        },
                        "电容": {
                          "type": "number",
                          "description": "Unit: F"
                        },
                        "介电常数": {
                          "type": "number",
                          "description": "Unit: C²/(N·M²）"
                        },
                        "介电损耗": {
                          "type": "string"
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "磁性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "object",
                    "properties": {
                      "磁导率": {
                        "type": "number",
                        "description": "Unit: H/m"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "力学性能"
                ]
              },
              {
                "required": [
                  "热性能"
                ]
              },
              {
                "required": [
                  "流变性能"
                ]
              },
              {
                "required": [
                  "光学性能"
                ]
              },
              {
                "required": [
                  "电性能"
                ]
              },
              {
                "required": [
                  "磁性能"
                ]
              }
            ]
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "高分子材料体系名称"
      ]
    },
    "schema_constraints": {
      "identifier": "高分子材料体系名称"
    }
  },
  {
    "template_id": "4136",
    "domain": "organic-polymer",
    "category": 145,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "聚合物结构-服役性能数据库",
      "description": "聚合物服役性能",
      "type": "object",
      "properties": {
        "高分子材料体系": {
          "type": "string"
        },
        "原料信息": {
          "type": "object",
          "properties": {
            "编号": {
              "type": "string"
            },
            "原料简称": {
              "type": "string"
            },
            "生产公司": {
              "type": "string"
            },
            "牌号": {
              "type": "string"
            },
            "数均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "重均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "分子量分布": {
              "type": "string"
            },
            "熔体指数": {
              "type": "number",
              "description": "Unit: g/10min"
            },
            "密度": {
              "type": "number",
              "description": "Unit: g/cm3"
            },
            "备注": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "高分子材料成型工艺": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "模压成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "预热温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "模压时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "模压温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "模压压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "冷却温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "冷却时间 ": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "模压成型"
                ]
              }
            ]
          }
        },
        "性能测试": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "疲劳性能": {
                "type": "object",
                "properties": {
                  "疲劳测试": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "疲劳曲线": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "疲劳时间": {
                              "type": "number",
                              "description": "Unit: s"
                            },
                            "疲劳位移": {
                              "type": "number",
                              "description": "Unit: mm"
                            },
                            "疲劳应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "疲劳性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "疲劳圈数": {
                              "type": "number",
                              "description": "Unit: 圈"
                            },
                            "每圈最大应变": {
                              "type": "number"
                            },
                            "每圈最小应变": {
                              "type": "number"
                            },
                            "每圈平均应变": {
                              "type": "number"
                            },
                            "每圈最大应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "每圈最小应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "每圈平均应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "非接触全场应变测试": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "还原疲劳曲线": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "疲劳时间": {
                              "type": "number",
                              "description": "Unit: s"
                            },
                            "疲劳应变": {
                              "type": "number"
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "还原性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "疲劳圈数": {
                              "type": "number",
                              "description": "Unit: 圈"
                            },
                            "还原疲劳曲线上每圈最大应变": {
                              "type": "number"
                            },
                            "还原疲劳曲线上每圈最小应变": {
                              "type": "number"
                            },
                            "还原疲劳曲线上每圈平均应变": {
                              "type": "number"
                            },
                            "疲劳测试照片集": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "File reference"
                              }
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "拉伸性能": {
                "type": "object",
                "properties": {
                  "拉伸测试": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "拉伸性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "拉伸位移": {
                              "type": "number",
                              "description": "Unit: mm"
                            },
                            "真应变": {
                              "type": "number"
                            },
                            "真应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "拉伸照片集": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "File reference"
                              }
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "疲劳性能"
                ]
              },
              {
                "required": [
                  "拉伸性能"
                ]
              }
            ]
          }
        },
        "微观结构表征": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "广角X射线衍射（WAXD）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "疲劳圈数或拉伸位移": {
                          "type": "string"
                        },
                        "结晶度": {
                          "type": "string"
                        },
                        "非晶含量": {
                          "type": "string"
                        },
                        "晶体取向度": {
                          "type": "string"
                        },
                        "二维WAXD图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维WAXD图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "小角X射线散射（SAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "疲劳圈数或拉伸位移": {
                          "type": "string"
                        },
                        "长周期": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "片晶厚度": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "二维SAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维SAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "超小角X射线散射（USAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "疲劳圈数或拉伸位移": {
                          "type": "string"
                        },
                        "空洞尺寸": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "空洞取向因子": {
                          "type": "string"
                        },
                        "散射不变量Q": {
                          "type": "number"
                        },
                        "二维USAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维USAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "广角X射线衍射（WAXD）"
                ]
              },
              {
                "required": [
                  "小角X射线散射（SAXS）"
                ]
              },
              {
                "required": [
                  "超小角X射线散射（USAXS）"
                ]
              }
            ]
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "高分子材料体系"
      ]
    },
    "schema_constraints": {
      "identifier": "高分子材料体系"
    }
  },
  {
    "template_id": "4139",
    "domain": "organic-polymer",
    "category": 145,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "聚合物原料-加工-结构-性能数据库-上海光源",
      "description": "此模板用于构建聚合物数据库-上海光源",
      "type": "object",
      "properties": {
        "高分子材料体系名称": {
          "type": "string"
        },
        "原料信息": {
          "type": "object",
          "properties": {
            "编号": {
              "type": "string"
            },
            "原料简称": {
              "type": "string"
            },
            "生产公司": {
              "type": "string"
            },
            "牌号": {
              "type": "string"
            },
            "数均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "重均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "分子量分布": {
              "type": "string"
            },
            "熔体指数": {
              "type": "number",
              "description": "Unit: g/10min"
            },
            "密度": {
              "type": "number",
              "description": "Unit: g/cm3"
            },
            "组分": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "序号": {
                    "type": "string"
                  },
                  "组分名称": {
                    "type": "string"
                  },
                  "简称（英文）": {
                    "type": "string"
                  },
                  "组分含量": {
                    "type": "string"
                  },
                  "其它信息": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "备注": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "加工成型工艺": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "模压成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "预热温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "模压时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "模压温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "模压压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "冷却温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "冷却时间 ": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出造粒成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "螺杆速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "牵引速度": {
                        "type": "number",
                        "description": "Unit: cm/s"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "注射成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "注射速率": {
                        "type": "string"
                      },
                      "注射压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "模具温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "喷嘴温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "保压压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "保压时间": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "冷却时间": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出流延成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊转速 ": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出流延双轴拉伸成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "拉伸预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "拉伸速度": {
                        "type": "number",
                        "description": "Unit: mm/s"
                      },
                      "应变速率": {
                        "type": "string"
                      },
                      "MD拉伸比": {
                        "type": "string"
                      },
                      "TD拉伸比": {
                        "type": "string"
                      },
                      "拉伸温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "双轴拉伸方式": {
                        "type": "string"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出流延单轴拉伸成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "拉伸预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "拉伸速度": {
                        "type": "number",
                        "description": "Unit: mm/s"
                      },
                      "应变速率": {
                        "type": "string"
                      },
                      "拉伸比": {
                        "type": "string"
                      },
                      "拉伸温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火时间 ": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出吹膜成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "吹胀比": {
                        "type": "string"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "模压成型"
                ]
              },
              {
                "required": [
                  "挤出造粒成型"
                ]
              },
              {
                "required": [
                  "注射成型"
                ]
              },
              {
                "required": [
                  "挤出流延成型"
                ]
              },
              {
                "required": [
                  "挤出流延双轴拉伸成型"
                ]
              },
              {
                "required": [
                  "挤出流延单轴拉伸成型"
                ]
              },
              {
                "required": [
                  "挤出吹膜成型"
                ]
              }
            ]
          }
        },
        "微观结构表征": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "光学显微镜（OM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的光学显微镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的光学显微镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "扫描电镜（SEM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的扫描电镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的扫描电镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "透射电镜（TEM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的透射电镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的透射电镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "原子力显微镜（AFM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的原子力显微镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的原子力显微镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  }
                },
                "additionalProperties": false
              },
              "红外光谱（IR）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "红外光谱图": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "其它红外光谱数据": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  }
                },
                "additionalProperties": false
              },
              "宽角X射线衍射或散射（WAXD）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "结晶度": {
                          "type": "string"
                        },
                        "晶体取向度": {
                          "type": "string"
                        },
                        "晶面间距": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "晶型的相对含量": {
                          "type": "string"
                        },
                        "晶面峰强度": {
                          "type": "string"
                        },
                        "结晶速率": {
                          "type": "number",
                          "description": "Unit: /s"
                        },
                        "二维WAXD图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "一维WAXD图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维WAXD图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "一维WAXD图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "结晶动力学数据集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "小角X射线衍射或散射（SAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "长周期": {
                          "type": "array",
                          "prefixItems": [
                            {
                              "type": "number"
                            },
                            {
                              "type": "number"
                            }
                          ],
                          "items": false,
                          "minItems": 2,
                          "description": "Numeric interval (nm)"
                        },
                        "片晶厚度": {
                          "type": "array",
                          "prefixItems": [
                            {
                              "type": "number"
                            },
                            {
                              "type": "number"
                            }
                          ],
                          "items": false,
                          "minItems": 2,
                          "description": "Numeric interval (nm)"
                        },
                        "片晶取向度": {
                          "type": "array",
                          "prefixItems": [
                            {
                              "type": "number"
                            },
                            {
                              "type": "number"
                            }
                          ],
                          "items": false,
                          "minItems": 2,
                          "description": "Numeric interval (%)"
                        },
                        "纤维状晶长度": {
                          "type": "array",
                          "prefixItems": [
                            {
                              "type": "number"
                            },
                            {
                              "type": "number"
                            }
                          ],
                          "items": false,
                          "minItems": 2,
                          "description": "Numeric interval (nm)"
                        },
                        "二维SAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "一维SAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维SAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "一维SAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "结晶动力学数据集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "SAXS-CT长周期分布图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "SAXS-CT长周期分布图集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "SAXS-CT片晶厚度分布图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "SAXS-CT片晶厚度分布图集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "SAXS-CT取向度分布图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "SAXS-CT取向度分布图集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "SAXS-CT结晶度分布图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "SAXS-CT结晶度分布图集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "超小角X射线衍射或散射（USAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "周期结构长周期 ": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "周期结构取向度 ": {
                          "type": "string"
                        },
                        "纤维状晶长度": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "二维USAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维USAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "小角中子散射（SANS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "分子链尺寸": {
                          "type": "number",
                          "description": "Unit: 埃"
                        },
                        "二维SANS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维SANS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "光学显微镜（OM）"
                ]
              },
              {
                "required": [
                  "扫描电镜（SEM）"
                ]
              },
              {
                "required": [
                  "透射电镜（TEM）"
                ]
              },
              {
                "required": [
                  "原子力显微镜（AFM）"
                ]
              },
              {
                "required": [
                  "红外光谱（IR）"
                ]
              },
              {
                "required": [
                  "宽角X射线衍射或散射（WAXD）"
                ]
              },
              {
                "required": [
                  "小角X射线衍射或散射（SAXS）"
                ]
              },
              {
                "required": [
                  "超小角X射线衍射或散射（USAXS）"
                ]
              },
              {
                "required": [
                  "小角中子散射（SANS）"
                ]
              }
            ]
          }
        },
        "性能测试": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "力学性能": {
                "type": "object",
                "properties": {
                  "拉伸性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "拉伸强度": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "屈服强度": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "弹性模量": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "断裂伸长率": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (%)"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "动态力学性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "储能模量": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "损耗模量": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "损耗因子": {
                              "type": "string"
                            },
                            "动态力学热分析（DMA）图片": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "Image reference"
                              }
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "弯曲性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "弯曲强度": {
                            "type": "string"
                          },
                          "弯曲模量": {
                            "type": "string"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "冲击性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "冲击强度": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval"
                          },
                          "单位": {
                            "type": "string"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "热性能": {
                "type": "object",
                "properties": {
                  "差示扫描量热仪（DSC）": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "玻璃化转变温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "结晶温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "熔融温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "粘流温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "结晶度": {
                              "type": "string"
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "导热测试仪": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "热导率": {
                            "type": "number",
                            "description": "Unit: W/(m.k)"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "热变形温度测试仪": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "热变形温度": {
                            "type": "string"
                          },
                          "维卡软化点": {
                            "type": "string"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "流变性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "剪切储能模量": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "剪切损耗模量": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "熔体黏度": {
                          "type": "number",
                          "description": "Unit: Pa·s"
                        },
                        "流变数据图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "光学性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "透明度": {
                          "type": "string"
                        },
                        "雾度": {
                          "type": "string"
                        },
                        "光泽度": {
                          "type": "string"
                        },
                        "折射率": {
                          "type": "string"
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "电性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "电导率": {
                          "type": "number",
                          "description": "Unit: S/m"
                        },
                        "体积电阻率": {
                          "type": "number",
                          "description": "Unit: Ωm"
                        },
                        "表面电阻率": {
                          "type": "number",
                          "description": "Unit: Ω"
                        },
                        "电容": {
                          "type": "number",
                          "description": "Unit: F"
                        },
                        "介电常数": {
                          "type": "number",
                          "description": "Unit: C²/(N·M²）"
                        },
                        "介电损耗": {
                          "type": "string"
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "磁性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "object",
                    "properties": {
                      "磁导率": {
                        "type": "number",
                        "description": "Unit: H/m"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "力学性能"
                ]
              },
              {
                "required": [
                  "热性能"
                ]
              },
              {
                "required": [
                  "流变性能"
                ]
              },
              {
                "required": [
                  "光学性能"
                ]
              },
              {
                "required": [
                  "电性能"
                ]
              },
              {
                "required": [
                  "磁性能"
                ]
              }
            ]
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "高分子材料体系名称"
      ]
    },
    "schema_constraints": {
      "identifier": "高分子材料体系名称"
    }
  },
  {
    "template_id": "4145",
    "domain": "organic-polymer",
    "category": 145,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "聚合物结构-注塑样-服役性能数据库",
      "description": "聚合物服役性能",
      "type": "object",
      "properties": {
        "高分子材料体系": {
          "type": "string"
        },
        "原料信息": {
          "type": "object",
          "properties": {
            "编号": {
              "type": "string"
            },
            "原料简称": {
              "type": "string"
            },
            "生产公司": {
              "type": "string"
            },
            "牌号": {
              "type": "string"
            },
            "数均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "重均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "分子量分布": {
              "type": "string"
            },
            "熔体指数": {
              "type": "number",
              "description": "Unit: g/10min"
            },
            "密度": {
              "type": "number",
              "description": "Unit: g/cm3"
            },
            "备注": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "高分子材料成型工艺": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "注塑成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "注射速率": {
                        "type": "number",
                        "description": "Unit: mm/s"
                      },
                      "模具温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "喷嘴温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "保压压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "保压时间": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "冷却时间": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "注塑成型"
                ]
              }
            ]
          }
        },
        "性能测试": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "疲劳性能": {
                "type": "object",
                "properties": {
                  "疲劳测试": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "疲劳曲线": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "疲劳时间": {
                              "type": "number",
                              "description": "Unit: s"
                            },
                            "疲劳位移": {
                              "type": "number",
                              "description": "Unit: mm"
                            },
                            "疲劳应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "疲劳性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "疲劳圈数": {
                              "type": "number",
                              "description": "Unit: 圈"
                            },
                            "每圈最大应变": {
                              "type": "number"
                            },
                            "每圈最小应变": {
                              "type": "number"
                            },
                            "每圈平均应变": {
                              "type": "number"
                            },
                            "每圈最大应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "每圈最小应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "每圈平均应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "非接触全场应变测试": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "还原疲劳曲线": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "疲劳时间": {
                              "type": "number",
                              "description": "Unit: s"
                            },
                            "疲劳应变": {
                              "type": "number"
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "还原性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "疲劳圈数": {
                              "type": "number",
                              "description": "Unit: 圈"
                            },
                            "还原疲劳曲线上每圈最大应变": {
                              "type": "number"
                            },
                            "还原疲劳曲线上每圈最小应变": {
                              "type": "number"
                            },
                            "还原疲劳曲线上每圈平均应变": {
                              "type": "number"
                            },
                            "疲劳测试照片集": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "File reference"
                              }
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "拉伸性能": {
                "type": "object",
                "properties": {
                  "拉伸测试": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "拉伸性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "拉伸位移": {
                              "type": "number",
                              "description": "Unit: mm"
                            },
                            "真应变": {
                              "type": "number"
                            },
                            "真应力": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "拉伸照片集": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "File reference"
                              }
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "疲劳性能"
                ]
              },
              {
                "required": [
                  "拉伸性能"
                ]
              }
            ]
          }
        },
        "微观结构表征": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "广角X射线衍射（WAXD）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "疲劳圈数或拉伸位移": {
                          "type": "string"
                        },
                        "结晶度": {
                          "type": "string"
                        },
                        "非晶含量": {
                          "type": "string"
                        },
                        "晶体取向度": {
                          "type": "string"
                        },
                        "二维WAXD图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维WAXD图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "小角X射线散射（SAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "疲劳圈数或拉伸位移": {
                          "type": "string"
                        },
                        "长周期": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "片晶厚度": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "二维SAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维SAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "超小角X射线散射（USAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "疲劳圈数或拉伸位移": {
                          "type": "string"
                        },
                        "空洞尺寸": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "空洞取向因子": {
                          "type": "string"
                        },
                        "散射不变量Q": {
                          "type": "number"
                        },
                        "二维USAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维USAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "广角X射线衍射（WAXD）"
                ]
              },
              {
                "required": [
                  "小角X射线散射（SAXS）"
                ]
              },
              {
                "required": [
                  "超小角X射线散射（USAXS）"
                ]
              }
            ]
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "高分子材料体系"
      ]
    },
    "schema_constraints": {
      "identifier": "高分子材料体系"
    }
  },
  {
    "template_id": "4146",
    "domain": "organic-polymer",
    "category": 145,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "聚合物加工-模拟-结构数据库",
      "description": "此模板仅用于聚合物注塑加工-模拟-结构数据库",
      "type": "object",
      "properties": {
        "高分子材料体系名称": {
          "type": "string"
        },
        "原料信息": {
          "type": "object",
          "properties": {
            "编号": {
              "type": "string"
            },
            "原料简称": {
              "type": "string"
            },
            "生产公司": {
              "type": "string"
            },
            "牌号": {
              "type": "string"
            },
            "数均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "重均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "分子量分布": {
              "type": "string"
            },
            "熔体指数": {
              "type": "number",
              "description": "Unit: g/10min"
            },
            "密度": {
              "type": "number",
              "description": "Unit: g/cm3"
            },
            "组分": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "序号": {
                    "type": "string"
                  },
                  "组分名称": {
                    "type": "string"
                  },
                  "简称（英文）": {
                    "type": "string"
                  },
                  "组分含量": {
                    "type": "string"
                  },
                  "其它信息": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "备注": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "注射成型": {
          "type": "object",
          "properties": {
            "仪器厂家": {
              "type": "string"
            },
            "仪器型号": {
              "type": "string"
            },
            "加工参数": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "机筒最高温度": {
                    "type": "number",
                    "description": "Unit: ℃"
                  },
                  "机筒最低温度": {
                    "type": "number",
                    "description": "Unit: ℃"
                  },
                  "喷嘴温度": {
                    "type": "number",
                    "description": "Unit: ℃"
                  },
                  "注射速率": {
                    "type": "string"
                  },
                  "注射压力": {
                    "type": "number",
                    "description": "Unit: MPa"
                  },
                  "保压压力": {
                    "type": "number",
                    "description": "Unit: MPa"
                  },
                  "保压时间": {
                    "type": "number",
                    "description": "Unit: s"
                  },
                  "冷却温度": {
                    "type": "number",
                    "description": "Unit: ℃"
                  },
                  "冷却时间": {
                    "type": "number",
                    "description": "Unit: s"
                  }
                },
                "additionalProperties": false
              }
            }
          },
          "additionalProperties": false
        },
        "模拟注射加工外场": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "模拟充填时间": {
                "type": "number",
                "description": "Unit: s"
              },
              "从表层到芯层的距离": {
                "type": "number",
                "description": "Unit: mm"
              },
              "填充阶段-最大剪切速率": {
                "type": "number",
                "description": "Unit: /s"
              },
              "填充阶段-温度": {
                "type": "number",
                "description": "Unit: ℃"
              },
              "填充阶段-最大剪切应力": {
                "type": "number",
                "description": "Unit: MPa"
              },
              "模拟保压时间": {
                "type": "number",
                "description": "Unit: s"
              }
            },
            "additionalProperties": false
          }
        },
        "宽角X射线衍射或散射（WAXD）": {
          "type": "object",
          "properties": {
            "仪器厂家": {
              "type": "string"
            },
            "仪器型号": {
              "type": "string"
            },
            "实验参数条件": {
              "type": "string"
            },
            "结构参数": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "对应α晶面（110）峰强": {
                    "type": "string"
                  },
                  "对应β晶面（110）峰强": {
                    "type": "string"
                  },
                  "对应α晶面（040）峰强": {
                    "type": "string"
                  },
                  "对应α晶面（130）峰强": {
                    "type": "string"
                  },
                  "对应α晶面（111）峰强": {
                    "type": "string"
                  },
                  "二维WAXD图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "一维WAXD图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false,
      "required": [
        "高分子材料体系名称"
      ]
    },
    "schema_constraints": {
      "identifier": "高分子材料体系名称"
    }
  },
  {
    "template_id": "4452",
    "domain": "organic-polymer",
    "category": 145,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "Polymeric Composition-Processing -Structure-Performance Database ",
      "description": "This template is used to build a polymeric composition - processing - structure - properties database",
      "type": "object",
      "properties": {
        "Name of polymer material system": {
          "type": "string"
        },
        "Raw material information": {
          "type": "object",
          "properties": {
            "Name": {
              "type": "string"
            },
            "Abbreviation": {
              "type": "string"
            },
            "Manufacturer": {
              "type": "string"
            },
            "Product brand": {
              "type": "string"
            },
            "Number-average molecular weight": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "Weight-average molecular weight": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "Molecular weight distribution": {
              "type": "string"
            },
            "Melt index": {
              "type": "number",
              "description": "Unit: g/10min"
            },
            "Density": {
              "type": "number",
              "description": "Unit: g/cm3"
            },
            "Composition": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "Sequence number": {
                    "type": "string"
                  },
                  "Composition name": {
                    "type": "string"
                  },
                  "Abbreviation": {
                    "type": "string"
                  },
                  "Composition content": {
                    "type": "string"
                  },
                  "Note": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "Note": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "Processing and molding technology": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "Compression molding": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Processing parameter": {
                    "type": "object",
                    "properties": {
                      "Preheating time": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "Preheating temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Compression time": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "Compression temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Compression pressure": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "Cooling temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Cooling time": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "Note": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "Extrusion molding": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Processing parameter": {
                    "type": "object",
                    "properties": {
                      "Minimum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Maximum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Die temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Feeding speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Screw speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Pulling speed": {
                        "type": "number",
                        "description": "Unit: cm/s"
                      },
                      "Note": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "Injection molding": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Processing parameter": {
                    "type": "object",
                    "properties": {
                      "Injection rate": {
                        "type": "string"
                      },
                      "Injection pressure": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "Mold temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Maximum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Minimum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Nozzle temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Packing pressure": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "Packing time": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "Cooling time": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "Note": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "Extrusion-casting molding": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Processing parameter": {
                    "type": "object",
                    "properties": {
                      "Feeding speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Screw speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Minimum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Maximum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Die temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Roller temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Roller speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Note": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "Extrusion-casting-biaxial drawing molding": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Processing parameter": {
                    "type": "object",
                    "properties": {
                      "Feeding speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Screw speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Minimum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Maximum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Die temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Roller temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Roller speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Drawing preheating time": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "Drawing rate": {
                        "type": "number",
                        "description": "Unit: mm/s"
                      },
                      "Strain rate": {
                        "type": "string"
                      },
                      "Drawing ratio (MD)": {
                        "type": "string"
                      },
                      "Drawing ratio (TD)": {
                        "type": "string"
                      },
                      "Drawing temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Annealing temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Annealing time": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "Biaxial drawing mode": {
                        "type": "string"
                      },
                      "Note": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "Extrusion-casting-uniaxial drawing molding": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Processing parameter": {
                    "type": "object",
                    "properties": {
                      "Feeding speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Screw speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Minimum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Maximum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Die temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Roller temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Roller speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Drawing preheating time": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "Drawing rate": {
                        "type": "number",
                        "description": "Unit: mm/s"
                      },
                      "Strain rate": {
                        "type": "string"
                      },
                      "Drawing ratio ": {
                        "type": "string"
                      },
                      "Drawing temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Annealing temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Annealing time": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "Note": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "Extrusion blowing molding": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Processing parameter": {
                    "type": "object",
                    "properties": {
                      "Feeding speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Screw speed": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "Minimum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Maximum barrel temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Die temperature": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "Die pressure": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "Blow-up ratio": {
                        "type": "string"
                      },
                      "Draw ratio": {
                        "type": "string"
                      },
                      "Note": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "Compression molding"
                ]
              },
              {
                "required": [
                  "Extrusion molding"
                ]
              },
              {
                "required": [
                  "Injection molding"
                ]
              },
              {
                "required": [
                  "Extrusion-casting molding"
                ]
              },
              {
                "required": [
                  "Extrusion-casting-biaxial drawing molding"
                ]
              },
              {
                "required": [
                  "Extrusion-casting-uniaxial drawing molding"
                ]
              },
              {
                "required": [
                  "Extrusion blowing molding"
                ]
              }
            ]
          }
        },
        "Microstructural characterization": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "Optical microscope（OM）": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Image of OM with scale bar": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "Image gallery of OM with scale bar": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "Note": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "Scanning electron microscope (SEM)": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Image of SEM with scale bar": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "Image gallery of SEM with scale bar": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "Note": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              " Transmission electron microscope (TEM)   ": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Image of TEM with scale bar": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "Image gallery of TEM with scale bar": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "Note": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              " Atomic Force Microscopy (AFM)   ": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Image of AFM with scale bar": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "Image gallery of AFM with scale bar": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "Note": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              " Infrared spectroscopy (IR)   ": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Infrared spectrogram": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "Other infrared spectrum data": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "Note": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "Wide-angle X-ray diffraction (WAXD)": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Structural parameter": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "Crystallinity": {
                          "type": "string"
                        },
                        "Orientation degree of crystals": {
                          "type": "string"
                        },
                        "Lattice spacing": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        " Relative content of polymorphism": {
                          "type": "string"
                        },
                        "Peak intensity of crystal plane": {
                          "type": "string"
                        },
                        "Crystallization rate": {
                          "type": "number",
                          "description": "Unit: /s"
                        },
                        " Two-dimensional WAXD image   ": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        " One-dimensional WAXD image   ": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        " Two-dimensional WAXD image gallery": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "One-dimensional WAXD image gallery": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "Crystallization kinetics data set": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "Video": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "Note": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "Small Angle X-ray scattering (SAXS)": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Structural parameter": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "Long period": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "Lamellar thickness": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "Orientation degree of lamellae": {
                          "type": "string"
                        },
                        "Fibrer-like crystal length": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "Two-dimensional SAXS image": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "One-dimensional SAXS image": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "Two-dimensional SAXS image gallery": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "One-dimensional SAXS image gallery": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "Crystallization kinetics data set": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "Video": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "Note": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "Ultra-small Angle X-ray scattering (USAXS)": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Structural parameter": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "Long period of periodic structure": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "Orientation of periodic structure": {
                          "type": "string"
                        },
                        "Fibrer-like crystal length": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "Two-dimensional USAXS image": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "Two-dimensional USAXS image gallery": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "Video": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "Note": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              " Small Angle neutron scattering (SANS)   ": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Structural parameter": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "Molecular chain size": {
                          "type": "number",
                          "description": "Unit: Å"
                        },
                        "Two-dimensional SANS image": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "Two-dimensional SANS image gallery": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "Note": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "Optical microscope（OM）"
                ]
              },
              {
                "required": [
                  "Scanning electron microscope (SEM)"
                ]
              },
              {
                "required": [
                  " Transmission electron microscope (TEM)   "
                ]
              },
              {
                "required": [
                  " Atomic Force Microscopy (AFM)   "
                ]
              },
              {
                "required": [
                  " Infrared spectroscopy (IR)   "
                ]
              },
              {
                "required": [
                  "Wide-angle X-ray diffraction (WAXD)"
                ]
              },
              {
                "required": [
                  "Small Angle X-ray scattering (SAXS)"
                ]
              },
              {
                "required": [
                  "Ultra-small Angle X-ray scattering (USAXS)"
                ]
              },
              {
                "required": [
                  " Small Angle neutron scattering (SANS)   "
                ]
              }
            ]
          }
        },
        "Performance characterization": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "Mechanical performance": {
                "type": "object",
                "properties": {
                  "Tensile performance": {
                    "type": "object",
                    "properties": {
                      "Instrument manufacturer": {
                        "type": "string"
                      },
                      "Instrument model": {
                        "type": "string"
                      },
                      "Experimental condition": {
                        "type": "string"
                      },
                      "Performance parameter": {
                        "type": "object",
                        "properties": {
                          "Tensile strength": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "Yield strength": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "Young's modulus": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "Elongation at break": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (%)"
                          },
                          "Note": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "Dynamic mechanical analysis (DMA)": {
                    "type": "object",
                    "properties": {
                      "Instrument manufacturer": {
                        "type": "string"
                      },
                      "Instrument model": {
                        "type": "string"
                      },
                      "Experimental condition": {
                        "type": "string"
                      },
                      "Performance parameter": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "Storage modulus": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "Loss modulus": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "Loss factor": {
                              "type": "string"
                            },
                            "Dynamic Mechanical Analysis (DMA) image": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "Image reference"
                              }
                            },
                            "Note": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "Flexural performance": {
                    "type": "object",
                    "properties": {
                      "Instrument manufacturer": {
                        "type": "string"
                      },
                      "Instrument model": {
                        "type": "string"
                      },
                      "Experimental condition": {
                        "type": "string"
                      },
                      "Performance parameter": {
                        "type": "object",
                        "properties": {
                          "Flexural strength": {
                            "type": "number",
                            "description": "Unit: MPa"
                          },
                          "Flexural modulus": {
                            "type": "number",
                            "description": "Unit: MPa"
                          },
                          "Note": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "Impact performance": {
                    "type": "object",
                    "properties": {
                      "Instrument manufacturer": {
                        "type": "string"
                      },
                      "Instrument  model": {
                        "type": "string"
                      },
                      "Experimental condition": {
                        "type": "string"
                      },
                      "Performance parameter": {
                        "type": "object",
                        "properties": {
                          "Impact strength": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval"
                          },
                          "Unit": {
                            "type": "string"
                          },
                          "Note": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "Thermal performance": {
                "type": "object",
                "properties": {
                  "Differential scanning calorimetry (DSC)": {
                    "type": "object",
                    "properties": {
                      "Instrument manufacturer": {
                        "type": "string"
                      },
                      "Instrument model": {
                        "type": "string"
                      },
                      "Experimental condition": {
                        "type": "string"
                      },
                      "Performance parameter": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "Glass transition temperature": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "Memory effect melting temperature": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "Crystalization temperature": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "Melting temperature": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "Viscous flow temperature": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "Crystallinity": {
                              "type": "string"
                            },
                            "Note": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "Thermal conductivity analysis": {
                    "type": "object",
                    "properties": {
                      "Instrument manufacturer": {
                        "type": "string"
                      },
                      "Instrument  model": {
                        "type": "string"
                      },
                      "Experiemental condition": {
                        "type": "string"
                      },
                      "Performance parameter": {
                        "type": "object",
                        "properties": {
                          "Thermal conductivity": {
                            "type": "number",
                            "description": "Unit: W/(m.k)"
                          },
                          "Note": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "Heat deflection temperature tester": {
                    "type": "object",
                    "properties": {
                      "Instrument manufacturer": {
                        "type": "string"
                      },
                      "Instrument  model": {
                        "type": "string"
                      },
                      "Experimental condition": {
                        "type": "string"
                      },
                      "Performance parameter": {
                        "type": "object",
                        "properties": {
                          "Heat deflection temperature (HDT)": {
                            "type": "number",
                            "description": "Unit: ℃"
                          },
                          "Vicat softening temperature": {
                            "type": "number",
                            "description": "Unit: ℃"
                          },
                          "Note": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "Rheological performance": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Performance parameter": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "Shear storage modulus": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "Shear loss modulus": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "Melt viscosity": {
                          "type": "number",
                          "description": "Unit: Pa·s"
                        },
                        "Rheological data  image": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "Note": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "Optical property": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Performance parameter": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "Transparency": {
                          "type": "number",
                          "description": "Unit: %"
                        },
                        "Opacity": {
                          "type": "number",
                          "description": "Unit: %"
                        },
                        "Glossiness ": {
                          "type": "string"
                        },
                        "Refractive index": {
                          "type": "string"
                        },
                        "Note": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "Electrical Property": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Performance parameter": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "Electrical conductivity": {
                          "type": "number",
                          "description": "Unit: S/m"
                        },
                        "Volume resistivity": {
                          "type": "number",
                          "description": "Unit: Ωm"
                        },
                        "Surface resistivity": {
                          "type": "number",
                          "description": "Unit: Ω"
                        },
                        "Capacitance": {
                          "type": "number",
                          "description": "Unit: F"
                        },
                        "Dielectric constant": {
                          "type": "number",
                          "description": "Unit: C²/(N·M²）"
                        },
                        "Dielectric loss": {
                          "type": "string"
                        },
                        "Note": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "Magnetic performance": {
                "type": "object",
                "properties": {
                  "Instrument manufacturer": {
                    "type": "string"
                  },
                  "Instrument model": {
                    "type": "string"
                  },
                  "Experimental condition": {
                    "type": "string"
                  },
                  "Performance parameter": {
                    "type": "object",
                    "properties": {
                      "Magnetic conductivity": {
                        "type": "number",
                        "description": "Unit: H/m"
                      },
                      "Note": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "Mechanical performance"
                ]
              },
              {
                "required": [
                  "Thermal performance"
                ]
              },
              {
                "required": [
                  "Rheological performance"
                ]
              },
              {
                "required": [
                  "Optical property"
                ]
              },
              {
                "required": [
                  "Electrical Property"
                ]
              },
              {
                "required": [
                  "Magnetic performance"
                ]
              }
            ]
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "Name of polymer material system"
      ]
    },
    "schema_constraints": {
      "identifier": "Name of polymer material system"
    }
  },
  {
    "template_id": "4458",
    "domain": "organic-polymer",
    "category": 145,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "聚合物原料-加工-结构-性能数据库-改",
      "description": "此模板用于构建聚合物数据库",
      "type": "object",
      "properties": {
        "高分子材料体系名称": {
          "type": "string"
        },
        "原料信息": {
          "type": "object",
          "properties": {
            "名称": {
              "type": "string"
            },
            "原料简称": {
              "type": "string"
            },
            "生产公司": {
              "type": "string"
            },
            "牌号": {
              "type": "string"
            },
            "数均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "重均分子量": {
              "type": "number",
              "description": "Unit: g/mol"
            },
            "分子量分布": {
              "type": "string"
            },
            "熔体指数": {
              "type": "number",
              "description": "Unit: g/10min"
            },
            "密度": {
              "type": "number",
              "description": "Unit: g/cm3"
            },
            "组分": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "序号": {
                    "type": "string"
                  },
                  "组分名称": {
                    "type": "string"
                  },
                  "简称（英文）": {
                    "type": "string"
                  },
                  "组分含量": {
                    "type": "string"
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            },
            "备注": {
              "type": "string"
            }
          },
          "additionalProperties": false
        },
        "加工成型工艺": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "模压成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "预热温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "模压时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "模压温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "模压压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "冷却温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "冷却时间 ": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出造粒": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "螺杆速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "牵引速度": {
                        "type": "number",
                        "description": "Unit: cm/s"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "注射成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "注射速率": {
                        "type": "string"
                      },
                      "注射压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "模具温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "喷嘴温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "保压压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "保压时间": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "冷却时间": {
                        "type": "number",
                        "description": "Unit: s"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出流延成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊转动速率": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "流延辊转速 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出流延双轴拉伸成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "拉伸预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "拉伸速度": {
                        "type": "number",
                        "description": "Unit: mm/s"
                      },
                      "应变速率": {
                        "type": "string"
                      },
                      "MD拉伸比": {
                        "type": "string"
                      },
                      "TD拉伸比": {
                        "type": "string"
                      },
                      "拉伸温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "双轴拉伸方式": {
                        "type": "string"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出流延单轴拉伸成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "流延辊转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "拉伸预热时间": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "拉伸速度": {
                        "type": "number",
                        "description": "Unit: mm/s"
                      },
                      "应变速率": {
                        "type": "string"
                      },
                      "拉伸比": {
                        "type": "string"
                      },
                      "拉伸温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火温度 ": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "退火时间 ": {
                        "type": "number",
                        "description": "Unit: min"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "挤出吹膜成型": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "加工参数": {
                    "type": "object",
                    "properties": {
                      "喂料速度": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "挤出螺杆转速": {
                        "type": "number",
                        "description": "Unit: r/min"
                      },
                      "机筒最低温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "机筒最高温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模温度": {
                        "type": "number",
                        "description": "Unit: ℃"
                      },
                      "口模压力": {
                        "type": "number",
                        "description": "Unit: MPa"
                      },
                      "吹胀比": {
                        "type": "string"
                      },
                      "拉伸比": {
                        "type": "string"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "模压成型"
                ]
              },
              {
                "required": [
                  "挤出造粒"
                ]
              },
              {
                "required": [
                  "注射成型"
                ]
              },
              {
                "required": [
                  "挤出流延成型"
                ]
              },
              {
                "required": [
                  "挤出流延双轴拉伸成型"
                ]
              },
              {
                "required": [
                  "挤出流延单轴拉伸成型"
                ]
              },
              {
                "required": [
                  "挤出吹膜成型"
                ]
              }
            ]
          }
        },
        "微观结构表征": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "光学显微镜（OM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的光学显微镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的光学显微镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "扫描电镜（SEM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的扫描电镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的扫描电镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "透射电镜（TEM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的透射电镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的透射电镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "原子力显微镜（AFM）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "带标尺的原子力显微镜图片": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "带标尺的原子力显微镜图片集": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "红外光谱（IR）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "红外光谱图": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "Image reference"
                    }
                  },
                  "其它红外光谱数据": {
                    "type": "array",
                    "items": {
                      "type": "string",
                      "format": "uri-reference",
                      "description": "File reference"
                    }
                  },
                  "备注": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              },
              "宽角X射线衍射（WAXD）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "结晶度": {
                          "type": "string"
                        },
                        "晶体取向度": {
                          "type": "string"
                        },
                        "晶面间距": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "晶型的相对含量": {
                          "type": "string"
                        },
                        "晶面峰强度": {
                          "type": "string"
                        },
                        "结晶速率": {
                          "type": "number",
                          "description": "Unit: /s"
                        },
                        "二维WAXD图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "一维WAXD图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维WAXD图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "一维WAXD图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "结晶动力学数据集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "视频": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "小角X射线散射（SAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "长周期": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "片晶厚度": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "片晶取向度": {
                          "type": "string"
                        },
                        "纤维状晶长度": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "二维SAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "一维SAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维SAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "一维SAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "结晶动力学数据集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "视频": {
                          "type": "string",
                          "format": "uri-reference",
                          "description": "File reference"
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "超小角X射线散射（USAXS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "周期结构长周期 ": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "周期结构取向度 ": {
                          "type": "string"
                        },
                        "纤维状晶长度": {
                          "type": "number",
                          "description": "Unit: nm"
                        },
                        "二维USAXS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维USAXS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "视频": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "小角中子散射（SANS）": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "实验参数条件": {
                    "type": "string"
                  },
                  "结构参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "分子链尺寸": {
                          "type": "number",
                          "description": "Unit: 埃"
                        },
                        "二维SANS图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "二维SANS图片集": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "光学显微镜（OM）"
                ]
              },
              {
                "required": [
                  "扫描电镜（SEM）"
                ]
              },
              {
                "required": [
                  "透射电镜（TEM）"
                ]
              },
              {
                "required": [
                  "原子力显微镜（AFM）"
                ]
              },
              {
                "required": [
                  "红外光谱（IR）"
                ]
              },
              {
                "required": [
                  "宽角X射线衍射（WAXD）"
                ]
              },
              {
                "required": [
                  "小角X射线散射（SAXS）"
                ]
              },
              {
                "required": [
                  "超小角X射线散射（USAXS）"
                ]
              },
              {
                "required": [
                  "小角中子散射（SANS）"
                ]
              }
            ]
          }
        },
        "性能测试": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "力学性能": {
                "type": "object",
                "properties": {
                  "拉伸性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "拉伸强度": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "屈服强度": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "弹性模量": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (MPa)"
                          },
                          "断裂伸长率": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval (%)"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "动态力学性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "储能模量": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "损耗模量": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "损耗因子": {
                              "type": "string"
                            },
                            "动态力学热分析（DMA）图片": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "Image reference"
                              }
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "弯曲性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "弯曲强度": {
                            "type": "number",
                            "description": "Unit: MPa"
                          },
                          "弯曲模量": {
                            "type": "number",
                            "description": "Unit: MPa"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "冲击性能": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "冲击强度": {
                            "type": "array",
                            "prefixItems": [
                              {
                                "type": "number"
                              },
                              {
                                "type": "number"
                              }
                            ],
                            "items": false,
                            "minItems": 2,
                            "description": "Numeric interval"
                          },
                          "单位": {
                            "type": "string"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "热性能": {
                "type": "object",
                "properties": {
                  "差示扫描量热仪（DSC）": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "玻璃化转变温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "记忆效应熔融温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "结晶温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "熔融温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "粘流温度": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "结晶度": {
                              "type": "string"
                            },
                            "备注": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  },
                  "导热测试仪": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "热导率": {
                            "type": "number",
                            "description": "Unit: W/(m.k)"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  },
                  "热变形温度测试仪": {
                    "type": "object",
                    "properties": {
                      "仪器厂家": {
                        "type": "string"
                      },
                      "仪器型号": {
                        "type": "string"
                      },
                      "测试条件": {
                        "type": "string"
                      },
                      "性能参数": {
                        "type": "object",
                        "properties": {
                          "热变形温度": {
                            "type": "number",
                            "description": "Unit: ℃"
                          },
                          "维卡软化点": {
                            "type": "number",
                            "description": "Unit: ℃"
                          },
                          "备注": {
                            "type": "string"
                          }
                        },
                        "additionalProperties": false
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              },
              "流变性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "剪切储能模量": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "剪切损耗模量": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "熔体黏度": {
                          "type": "number",
                          "description": "Unit: Pa·s"
                        },
                        "流变数据图片": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "光学性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "透明度": {
                          "type": "number",
                          "description": "Unit: %"
                        },
                        "雾度": {
                          "type": "number",
                          "description": "Unit: %"
                        },
                        "光泽度": {
                          "type": "string"
                        },
                        "折射率": {
                          "type": "string"
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "电性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "电导率": {
                          "type": "number",
                          "description": "Unit: S/m"
                        },
                        "体积电阻率": {
                          "type": "number",
                          "description": "Unit: Ωm"
                        },
                        "表面电阻率": {
                          "type": "number",
                          "description": "Unit: Ω"
                        },
                        "电容": {
                          "type": "number",
                          "description": "Unit: F"
                        },
                        "介电常数": {
                          "type": "number",
                          "description": "Unit: C²/(N·M²）"
                        },
                        "介电损耗": {
                          "type": "string"
                        },
                        "备注": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              },
              "磁性能": {
                "type": "object",
                "properties": {
                  "仪器厂家": {
                    "type": "string"
                  },
                  "仪器型号": {
                    "type": "string"
                  },
                  "测试条件": {
                    "type": "string"
                  },
                  "性能参数": {
                    "type": "object",
                    "properties": {
                      "磁导率": {
                        "type": "number",
                        "description": "Unit: H/m"
                      },
                      "备注": {
                        "type": "string"
                      }
                    },
                    "additionalProperties": false
                  }
                },
                "additionalProperties": false
              }
            },
            "additionalProperties": false,
            "oneOf": [
              {
                "required": [
                  "力学性能"
                ]
              },
              {
                "required": [
                  "热性能"
                ]
              },
              {
                "required": [
                  "流变性能"
                ]
              },
              {
                "required": [
                  "光学性能"
                ]
              },
              {
                "required": [
                  "电性能"
                ]
              },
              {
                "required": [
                  "磁性能"
                ]
              }
            ]
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "高分子材料体系名称"
      ]
    },
    "schema_constraints": {
      "identifier": "高分子材料体系名称"
    }
  },
  {
    "template_id": "5727",
    "domain": "organic-polymer",
    "category": 206,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "共聚PA6T系_玻璃化转变温度与能量的关系",
      "description": "共聚PA6T系_玻璃化转变温度与能量的关系",
      "type": "object",
      "properties": {
        "共聚物分类": {
          "type": "string"
        },
        "PA6T共聚半芳香族聚酰胺能量变化": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "PA6T共聚物": {
                "type": "string"
              },
              "化学结构式": {
                "type": "string"
              },
              "PA6T含量": {
                "type": "number"
              },
              "温度范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval"
              },
              "能量范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval"
              },
              "温度": {
                "type": "number"
              },
              "能量": {
                "type": "number"
              }
            },
            "additionalProperties": false
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "共聚物分类"
      ]
    },
    "schema_constraints": {
      "identifier": "共聚物分类"
    }
  },
  {
    "template_id": "5728",
    "domain": "organic-polymer",
    "category": 206,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "共聚PA6T系_玻璃化转变温度与密度关系",
      "description": "共聚PA6T系_玻璃化转变温度与密度关系",
      "type": "object",
      "properties": {
        "共聚物名称": {
          "type": "string"
        },
        "PA6T共聚半芳香族聚酰胺密度变化": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "PA6T共聚物": {
                "type": "string"
              },
              "化学结构式": {
                "type": "string"
              },
              "PA6T含量": {
                "type": "number"
              },
              "温度范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval"
              },
              "密度范围": {
                "type": "array",
                "prefixItems": [
                  {
                    "type": "number"
                  },
                  {
                    "type": "number"
                  }
                ],
                "items": false,
                "minItems": 2,
                "description": "Numeric interval"
              },
              "温度": {
                "type": "number"
              },
              "密度": {
                "type": "number"
              }
            },
            "additionalProperties": false
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "共聚物名称"
      ]
    },
    "schema_constraints": {
      "identifier": "共聚物名称"
    }
  },
  {
    "template_id": "4313",
    "domain": "organic-polymer",
    "category": 54,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "聚合物材料性能参数",
      "description": "聚合物材料性能参数",
      "type": "object",
      "properties": {
        "塑料简称": {
          "type": "string"
        },
        "塑料全称": {
          "type": "string"
        },
        "组成": {
          "type": "string"
        },
        "Tg/℃": {
          "type": "string"
        },
        "Tm/℃": {
          "type": "string"
        },
        "静摩擦系数": {
          "type": "string"
        },
        "动摩擦系数": {
          "type": "string"
        },
        "磨损率 (1015m3/Nm)": {
          "type": "string"
        },
        "PV值": {
          "type": "number",
          "description": "Unit: 106N/ms"
        },
        "参考文献": {
          "type": "string"
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {
      "identifier": "塑料简称"
    }
  },
  {
    "template_id": "4409",
    "domain": "organic-polymer",
    "category": 54,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高聚物的玻璃化转化温度",
      "description": "高聚物从粘流[状]态向玻璃态转变时的温度，称为高聚物的玻璃化。",
      "type": "object",
      "properties": {
        "高聚物名称": {
          "type": "string"
        },
        "Tg，℃": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "高聚物名称"
      ]
    },
    "schema_constraints": {
      "identifier": "高聚物名称"
    }
  },
  {
    "template_id": "4414",
    "domain": "organic-polymer",
    "category": 54,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高聚物的熔点、熔化热和熔化熵",
      "description": "高聚物的熔点、熔化热和熔化熵",
      "type": "object",
      "properties": {
        "高聚物名称": {
          "type": "string"
        },
        "熔点Tm（℃）": {
          "type": "string"
        },
        "熔化热△Hu（kJ·mol－1）": {
          "type": "string"
        },
        "熔化热△Hu（kJ·kg－1）": {
          "type": "string"
        },
        "熔化熵△Su（J·mol-1·K-1）": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "高聚物名称"
      ]
    },
    "schema_constraints": {
      "identifier": "高聚物名称"
    }
  },
  {
    "template_id": "5012",
    "domain": "organic-polymer",
    "category": 80,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子聚合物服役性能",
      "description": "高分子聚合物服役性能",
      "type": "object",
      "properties": {
        "高分子聚合物服役性能": {
          "type": "string"
        },
        "高分子聚合物": {
          "type": "object",
          "properties": {
            "环氧树脂涂层": {
              "type": "object",
              "properties": {
                "单体名称": {
                  "type": "string"
                },
                "单体分子式": {
                  "type": "string"
                },
                "单体分子量": {
                  "type": "number",
                  "description": "Unit: Da"
                },
                "单体熔点": {
                  "type": "number",
                  "description": "Unit: ℃"
                },
                "固化剂类别": {
                  "type": "string"
                },
                "溶剂类别": {
                  "type": "string"
                },
                "聚合方式": {
                  "type": "string"
                },
                "聚合物分子量": {
                  "type": "number",
                  "description": "Unit: Da"
                },
                "固化方式": {
                  "type": "string"
                },
                "填料名称": {
                  "type": "string"
                },
                "填料型号": {
                  "type": "string"
                },
                "填料化学成分": {
                  "type": "string"
                },
                "填料吸油值": {
                  "type": "number"
                },
                "填料粒径分布": {
                  "type": "number"
                },
                "树脂漆类型": {
                  "type": "string",
                  "enum": [
                    "底漆",
                    "面漆",
                    "中间漆"
                  ]
                },
                "树脂漆细度": {
                  "type": "number",
                  "description": "Unit: μm"
                },
                "树脂漆固含量": {
                  "type": "number",
                  "description": "Unit: %"
                },
                "树脂漆稳定性": {
                  "type": "string"
                },
                "树脂漆柔韧性": {
                  "type": "number",
                  "description": "Unit: mm"
                },
                "树脂漆耐冲击": {
                  "type": "number",
                  "description": "Unit: cm"
                },
                "树脂漆附着力": {
                  "type": "number",
                  "description": "Unit: 级"
                },
                "树脂漆硬度": {
                  "type": "string"
                },
                "树脂漆厚度": {
                  "type": "number",
                  "description": "Unit: μm"
                },
                "树脂漆服役场景": {
                  "type": "string"
                },
                "树脂漆服役条件": {
                  "type": "string"
                },
                "树脂漆服役时间": {
                  "type": "number",
                  "description": "Unit: 天"
                },
                "树脂漆色差": {
                  "type": "number",
                  "description": "Unit: Delta E"
                },
                "树脂漆阻抗": {
                  "type": "number",
                  "description": "Unit: Ω·cm2"
                },
                "树脂漆腐蚀电流": {
                  "type": "number",
                  "description": "Unit: μA"
                },
                "树脂漆宏观形貌": {
                  "type": "string",
                  "format": "uri-reference",
                  "description": "Image reference"
                },
                "树脂漆防污效率": {
                  "type": "number"
                }
              },
              "additionalProperties": false
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false,
      "required": [
        "高分子聚合物服役性能"
      ]
    },
    "schema_constraints": {
      "identifier": "高分子聚合物服役性能"
    }
  },
  {
    "template_id": "5014",
    "domain": "organic-polymer",
    "category": 80,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子塑料服役性能",
      "description": "高分子塑料服役性能",
      "type": "object",
      "properties": {
        "高分子塑料服役性能": {
          "type": "string"
        },
        "高分子塑料": {
          "type": "object",
          "properties": {
            "样品名称": {
              "type": "string"
            },
            "样品牌号": {
              "type": "string"
            },
            "供应商": {
              "type": "string"
            },
            "制备工艺与条件": {
              "type": "string"
            },
            "实验分类": {
              "type": "string"
            },
            "实验地点": {
              "type": "string"
            },
            "实验标准": {
              "type": "string"
            },
            "投样日期": {
              "type": "string"
            },
            "取样日期": {
              "type": "string"
            },
            "实验周期": {
              "type": "string"
            },
            "实验条件": {
              "type": "string"
            },
            "色差": {
              "type": "number",
              "description": "Unit: ΔE"
            },
            "光泽度": {
              "type": "number",
              "description": "Unit: %"
            },
            "黄度": {
              "type": "string"
            },
            "冲击强度": {
              "type": "number",
              "description": "Unit: KJ/m2"
            },
            "拉伸强度": {
              "type": "number",
              "description": "Unit: MPa"
            },
            "断裂伸长率": {
              "type": "number",
              "description": "Unit: %"
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false,
      "required": [
        "高分子塑料服役性能"
      ]
    },
    "schema_constraints": {
      "identifier": "高分子塑料服役性能"
    }
  },
  {
    "template_id": "1616",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子基复合材料-原材料-树脂基体",
      "description": "连续纤维增强树脂基复合材料：原材料-树脂基体",
      "type": "object",
      "properties": {
        "航空复合材料热压工艺全要素工艺数据库和知识库": {
          "type": "string"
        },
        "原材料": {
          "type": "object",
          "properties": {
            "基体": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "材料大类": {
                    "type": "string",
                    "enum": [
                      "热固性基体",
                      "热塑性基体"
                    ]
                  },
                  "材料小类": {
                    "type": "string",
                    "enum": [
                      "中温固化环氧树脂",
                      "高温固化环氧树脂",
                      "双马来酰亚胺树脂",
                      "聚酰亚胺树脂",
                      "氰酸酯树脂",
                      "其他热固性树脂",
                      "聚醚醚酮",
                      "其他热塑性树脂"
                    ]
                  },
                  "材料牌号": {
                    "type": "string"
                  },
                  "密度（g/cm3）": {
                    "type": "string"
                  },
                  "玻璃化转变温度（℃）": {
                    "type": "string"
                  },
                  "拉伸强度（MPa）": {
                    "type": "string"
                  },
                  "拉伸弹性模量（GPa）": {
                    "type": "string"
                  },
                  "弯曲强度（MPa）": {
                    "type": "string"
                  },
                  "热膨胀系数（1e-6/℃）": {
                    "type": "string"
                  },
                  "断裂伸长率（%）": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "1618",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子基复合材料-中间材料-预浸料",
      "description": "连续纤维增强树脂基复合材料：中间材料-预浸料",
      "type": "object",
      "properties": {
        "航空复合材料热压工艺全要素工艺数据库和知识库": {
          "type": "string"
        },
        "中间材料": {
          "type": "object",
          "properties": {
            "预浸料": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "材料大类": {
                    "type": "string"
                  },
                  "材料小类": {
                    "type": "string"
                  },
                  "材料牌号": {
                    "type": "string"
                  },
                  "树脂质量分数（%）": {
                    "type": "string"
                  },
                  "挥发分质量分数（%）": {
                    "type": "string"
                  },
                  "单位面积纤维质量（g/m2）": {
                    "type": "string"
                  },
                  "单层预浸料压厚（mm）": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "1619",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子基复合材料-复合材料-单层板",
      "description": "连续纤维增强树脂基复合材料：复合材料-单层板",
      "type": "object",
      "properties": {
        "航空复合材料热压工艺全要素工艺数据库和知识库": {
          "type": "string"
        },
        "复合材料": {
          "type": "object",
          "properties": {
            "单层板": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "材料类型": {
                    "type": "string",
                    "enum": [
                      "其它纤维复合材料性能",
                      "碳纤维环氧树脂基复合材料",
                      "碳纤维双马来酰亚胺树脂基复合材料",
                      "碳纤维聚酰亚胺树脂基复合材料",
                      "芳纶织物复合材料",
                      "玻璃纤维环氧树脂基复合材料",
                      "玻璃纤维酚醛树脂基复合材料",
                      "玻璃纤维双马来酰亚胺树脂基复合材料"
                    ]
                  },
                  "材料牌号": {
                    "type": "string"
                  },
                  "密度（g/cm3）": {
                    "type": "string"
                  },
                  "厚度（mm）": {
                    "type": "string"
                  },
                  "纵向拉伸强度（MPa）": {
                    "type": "string"
                  },
                  "纵向拉伸模量E11t（GPa）": {
                    "type": "string"
                  },
                  "横向拉伸强度（MPa）": {
                    "type": "string"
                  },
                  "横向拉伸模量E22t（GPa）": {
                    "type": "string"
                  },
                  "泊松比v12": {
                    "type": "string"
                  },
                  "纵向压缩强度（MPa）": {
                    "type": "string"
                  },
                  "纵向压缩模量E11c（GPa）": {
                    "type": "string"
                  },
                  "横向压缩强度（MPa）": {
                    "type": "string"
                  },
                  "横向压缩模量E22c（GPa）": {
                    "type": "string"
                  },
                  "纵横剪切强度（MPa）": {
                    "type": "string"
                  },
                  "纵横剪切弹性模量G12（GPa）": {
                    "type": "string"
                  },
                  "层间剪切强度（MPa）": {
                    "type": "string"
                  },
                  "纵向弯曲强度（MPa）": {
                    "type": "string"
                  },
                  "纵向弯曲弹性模量（GPa）": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "1620",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子基复合材料-工艺数据-热压罐工艺",
      "description": "连续纤维增强树脂基复合材料：工艺数据-热压罐工艺",
      "type": "object",
      "properties": {
        "航空复合材料热压工艺全要素工艺数据库和知识库": {
          "type": "string"
        },
        "工艺数据": {
          "type": "object",
          "properties": {
            "热压罐工艺曲线": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "材料牌号": {
                    "type": "string"
                  },
                  "升温速率（℃/min）": {
                    "type": "string"
                  },
                  "保温平台温度（℃）和时间（min）": {
                    "type": "string"
                  },
                  "降温速率（℃/min）": {
                    "type": "string"
                  },
                  "压力曲线（MPa）": {
                    "type": "string"
                  },
                  "真空度描述": {
                    "type": "string"
                  },
                  "生产厂家": {
                    "type": "string"
                  }
                },
                "additionalProperties": false
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2236",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子基复合材料多尺度性能仿真数据库——2微观仿真",
      "description": "该数据库汇总了课题组建立的代表性体积单元模型、单丝界面仿真模型、纤维、树脂及复合界面的粗粒化模型",
      "type": "object",
      "properties": {
        "代表性体积单元RVE模型": {
          "type": "object",
          "properties": {
            "RVE模型": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "基本信息": {
                    "type": "string"
                  },
                  "模型": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "模型建立图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "模型结果图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "拉伸强度仿真计算结果": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "拉伸强度实验测试结果": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "弹性模量仿真计算结果": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "弹性模量实验测试结果": {
                          "type": "number",
                          "description": "Unit: MPa"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            }
          },
          "additionalProperties": false
        },
        "单根纤维树脂界面模型": {
          "type": "object",
          "properties": {
            "单丝拉拔仿真": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "基本信息": {
                    "type": "string"
                  },
                  "模型": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "模型建立图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "模型结果图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "拉伸强度仿真计算结果": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "拉伸强度实验测试结果": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "弹性模量仿真计算结果": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "弹性模量实验测试结果": {
                          "type": "number",
                          "description": "Unit: MPa"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            }
          },
          "additionalProperties": false
        },
        "粗粒化仿真模型": {
          "type": "object",
          "properties": {
            "环氧树脂粗粒化模型": {
              "type": "object",
              "properties": {
                "环氧树脂粗粒化模型": {
                  "type": "array",
                  "items": {
                    "type": "object",
                    "properties": {
                      "基本信息1": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "材料": {
                              "type": "string"
                            },
                            "分子量": {
                              "type": "string"
                            },
                            "粘度": {
                              "type": "string"
                            },
                            "增韧剂": {
                              "type": "string"
                            },
                            "增韧剂用量": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "基本信息2": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "固化剂": {
                              "type": "string"
                            },
                            "固化剂用量": {
                              "type": "string"
                            },
                            "软化点": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "熔点": {
                              "type": "number",
                              "description": "Unit: ℃"
                            },
                            "固化条件": {
                              "type": "string"
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "模型": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "模型建立图": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "Image reference"
                              }
                            },
                            "模型结果图": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "Image reference"
                              }
                            },
                            "文献参考模型图": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "Image reference"
                              }
                            },
                            "文献来源": {
                              "type": "array",
                              "items": {
                                "type": "string",
                                "format": "uri-reference",
                                "description": "File reference"
                              }
                            }
                          },
                          "additionalProperties": false
                        }
                      },
                      "性能数据": {
                        "type": "array",
                        "items": {
                          "type": "object",
                          "properties": {
                            "弹性模量": {
                              "type": "number",
                              "description": "Unit: GPa"
                            },
                            "拉伸强度": {
                              "type": "number",
                              "description": "Unit: MPa"
                            },
                            "玻璃化转变温度Tg": {
                              "type": "number",
                              "description": "Unit: ℃"
                            }
                          },
                          "additionalProperties": false
                        }
                      }
                    },
                    "additionalProperties": false
                  }
                }
              },
              "additionalProperties": false
            },
            "纤维粗粒化模型": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "基本信息1": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "材料": {
                          "type": "string"
                        },
                        "类型": {
                          "type": "string"
                        },
                        "密度": {
                          "type": "string"
                        },
                        "线密度": {
                          "type": "string"
                        },
                        "伸长率": {
                          "type": "number",
                          "description": "Unit: %"
                        }
                      },
                      "additionalProperties": false
                    }
                  },
                  "基本信息2": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "拉伸模量": {
                          "type": "number",
                          "description": "Unit: GPa"
                        },
                        "拉伸强度": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "生产厂家": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  },
                  "模型": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "模型建立图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "模型结果图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "文献参考模型图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "文献来源": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        }
                      },
                      "additionalProperties": false
                    }
                  },
                  "性能数据": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "弹性模量": {
                          "type": "number",
                          "description": "Unit: GPa"
                        },
                        "拉伸强度": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "伸长量": {
                          "type": "number",
                          "description": "Unit: %"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            },
            "复合界面粗粒化模型": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "基本信息": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "材料": {
                          "type": "string"
                        },
                        "纤维类型": {
                          "type": "string"
                        },
                        "固化工艺": {
                          "type": "string"
                        },
                        "纤维表面处理": {
                          "type": "string"
                        }
                      },
                      "additionalProperties": false
                    }
                  },
                  "模型": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "模型建立图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "模型结果图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "文献参考模型图": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "Image reference"
                          }
                        },
                        "文献来源": {
                          "type": "array",
                          "items": {
                            "type": "string",
                            "format": "uri-reference",
                            "description": "File reference"
                          }
                        }
                      },
                      "additionalProperties": false
                    }
                  },
                  "性能数据": {
                    "type": "array",
                    "items": {
                      "type": "object",
                      "properties": {
                        "剪切强度": {
                          "type": "number",
                          "description": "Unit: MPa"
                        },
                        "相互作用能": {
                          "type": "number",
                          "description": "Unit: Keal/mol"
                        }
                      },
                      "additionalProperties": false
                    }
                  }
                },
                "additionalProperties": false
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2663",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子基复合材料理化性能",
      "description": "高分子基复合材料理化性能测试结果，包括玻璃化转变温度、纤维体积含量、孔隙率。",
      "type": "object",
      "properties": {
        "试样来源——试板批次号": {
          "type": "string"
        },
        "试样来源——试板编号": {
          "type": "string"
        },
        "样品编号": {
          "type": "string"
        },
        "增强体类别": {
          "type": "string",
          "enum": [
            "碳",
            "芳纶",
            "玻璃",
            "聚酰亚胺",
            "石英",
            "其他"
          ]
        },
        "增强体形式": {
          "type": "string",
          "enum": [
            "单向",
            "2D织物",
            "3D织物",
            "2.5D织物"
          ]
        },
        "基体类别": {
          "type": "string",
          "enum": [
            "环氧",
            "酚醛",
            "聚酰亚胺"
          ]
        },
        "基体固化温度范围": {
          "type": "string",
          "enum": [
            "室温以下",
            "室温～50℃",
            "50～130℃",
            "130℃以上"
          ]
        },
        "测试标准": {
          "type": "string"
        },
        "测试条件": {
          "type": "string",
          "enum": [
            "室温干态",
            "低温干态",
            "高温干态",
            "高温湿态",
            "其他"
          ]
        },
        "性能名称": {
          "type": "string",
          "enum": [
            "玻璃化转变温度（单位℃）",
            "纤维体积含量（单位 %）",
            "孔隙率（单位%）",
            "玻璃化转变温度-Tan (delta)（单位℃）"
          ]
        },
        "性能值": {
          "type": "string"
        },
        "测试机构": {
          "type": "string"
        },
        "附图": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "其他说明": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "试样来源——试板批次号",
        "试样来源——试板编号",
        "样品编号",
        "增强体类别",
        "基体类别",
        "测试标准",
        "性能名称",
        "性能值"
      ]
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2669",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子基复合材料力学性能",
      "description": "高通量工艺试验系统制备的复合材料样品基本力学性能。",
      "type": "object",
      "properties": {
        "试样来源——试板批次号": {
          "type": "string"
        },
        "试样来源——试板编号": {
          "type": "string"
        },
        "样品编号": {
          "type": "string"
        },
        "增强体类别": {
          "type": "string",
          "enum": [
            "碳",
            "芳纶",
            "玻璃",
            "聚酰亚胺",
            "石英",
            "其他"
          ]
        },
        "增强体形式": {
          "type": "string",
          "enum": [
            "单向",
            "2D织物",
            "3D织物",
            "2.5D织物"
          ]
        },
        "基体类别": {
          "type": "string",
          "enum": [
            "环氧",
            "酚醛",
            "聚酰亚胺"
          ]
        },
        "测试标准": {
          "type": "string"
        },
        "力学性能": {
          "type": "array",
          "items": {
            "type": "object",
            "properties": {
              "试验类型": {
                "type": "string",
                "enum": [
                  "拉伸",
                  "压缩",
                  "纵横剪切",
                  "层间剪切",
                  "冲击后压缩"
                ]
              },
              "试验方向": {
                "type": "string"
              },
              "模量": {
                "type": "number",
                "description": "Unit: GPa"
              },
              "模量离散系数": {
                "type": "number",
                "description": "Unit: %"
              },
              "强度": {
                "type": "number",
                "description": "Unit: MPa"
              },
              "强度离散系数": {
                "type": "number",
                "description": "Unit: %"
              }
            },
            "additionalProperties": false,
            "required": [
              "试验类型"
            ]
          }
        },
        "测试机构": {
          "type": "string"
        },
        "附图": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "其他说明": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "试样来源——试板批次号",
        "试样来源——试板编号",
        "测试标准"
      ]
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2908",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "环氧树脂基复合材料物性数据--Tg(干态)",
      "description": "环氧树脂基复合材料物性数据--Tg(干态)",
      "type": "object",
      "properties": {
        "材料名称": {
          "type": "string"
        },
        "玻璃化转变温度Tg(干态)/℃": {
          "type": "string"
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "2917",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "环氧树脂基复合材料物性数据--典型拉伸强度",
      "description": "环氧树脂基复合材料物性数据--典型拉伸强度",
      "type": "object",
      "properties": {
        "材料名称": {
          "type": "string"
        },
        "典型拉伸强度/MPa": {
          "type": "string"
        }
      },
      "additionalProperties": false
    },
    "schema_constraints": {}
  },
  {
    "template_id": "3430",
    "domain": "organic-polymer",
    "category": 113,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "PVDF/BTO复合材料介电击穿性能相场模拟",
      "description": "PVDF/BaTiO3复合材料介电击穿性能相场模拟",
      "type": "object",
      "properties": {
        "材料体系": {
          "type": "string"
        },
        "基体材料（PVDF）介电常数": {
          "type": "number"
        },
        "增强体材料（BTO）介电常数": {
          "type": "number"
        },
        "界面介电常数": {
          "type": "number"
        },
        "击穿相介电常数": {
          "type": "number"
        },
        "击穿进程图": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "输入文件": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "File reference"
          }
        },
        "输出文件": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "File reference"
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "材料体系"
      ]
    },
    "schema_constraints": {
      "identifier": "材料体系"
    }
  },
  {
    "template_id": "3926",
    "domain": "organic-polymer",
    "category": 43,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "太赫兹-聚四氟乙烯",
      "description": "太赫兹-聚四氟乙烯材料的实验数据",
      "type": "object",
      "properties": {
        "应力光学系数a": {
          "type": "string"
        },
        "应力光学系数b": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "应力光学系数a"
      ]
    },
    "schema_constraints": {
      "identifier": "应力光学系数a"
    }
  },
  {
    "template_id": "5015",
    "domain": "organic-polymer",
    "category": 80,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "高分子橡胶服役性能",
      "description": "高分子橡胶服役性能",
      "type": "object",
      "properties": {
        "高分子橡胶服役性能": {
          "type": "string"
        },
        "高分子橡胶": {
          "type": "object",
          "properties": {
            "材料名称": {
              "type": "string"
            },
            "应用场景": {
              "type": "string"
            },
            "供应商": {
              "type": "string"
            },
            "实验分类": {
              "type": "string"
            },
            "实验地点": {
              "type": "string"
            },
            "实验标准": {
              "type": "string"
            },
            "投样日期": {
              "type": "string"
            },
            "取样日期": {
              "type": "string"
            },
            "实验周期": {
              "type": "string"
            },
            "体积电阻率": {
              "type": "number",
              "description": "Unit: Ω.m"
            },
            "表面电阻率": {
              "type": "number",
              "description": "Unit: Ω"
            },
            "介损": {
              "type": "number",
              "description": "Unit: %"
            },
            "介电常数": {
              "type": "string"
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false,
      "required": [
        "高分子橡胶服役性能"
      ]
    },
    "schema_constraints": {
      "identifier": "高分子橡胶服役性能"
    }
  },
  {
    "template_id": "3432",
    "domain": "organic-polymer",
    "category": 113,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "PVDF/BTO复合材料等效介电常数性能高通量计算",
      "description": "PVDF/BaTiO3复合材料等效介电常数性能高通量计算",
      "type": "object",
      "properties": {
        "材料体系": {
          "type": "string"
        },
        "基体（PVDF）介电常数": {
          "type": "number"
        },
        "填料（BTO）介电常数": {
          "type": "number"
        },
        "显微结构参数": {
          "type": "string"
        },
        "高通量计算等效介电常数功能图": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "输入文件": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "File reference"
          }
        },
        "输出文件": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "File reference"
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "材料体系"
      ]
    },
    "schema_constraints": {
      "identifier": "材料体系"
    }
  },
  {
    "template_id": "4108",
    "domain": "organic-polymer",
    "category": 1,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "聚合物分散液晶的成分及性能",
      "description": "新",
      "type": "object",
      "properties": {
        "复合材料名称": {
          "type": "string"
        },
        "高分子含量": {
          "type": "string"
        },
        "5CB含量": {
          "type": "string"
        },
        "7CB含量": {
          "type": "string"
        },
        "8OCB含量": {
          "type": "string"
        },
        "5CT含量": {
          "type": "string"
        },
        "材料应用温度": {
          "type": "string"
        },
        "作用势强度": {
          "type": "string"
        },
        "电场强度": {
          "type": "string"
        },
        "取向度(S)": {
          "type": "string"
        }
      },
      "additionalProperties": false,
      "required": [
        "复合材料名称"
      ]
    },
    "schema_constraints": {
      "identifier": "数据 ID"
    }
  },
  {
    "template_id": "4121",
    "domain": "organic-polymer",
    "category": 113,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "基于硫醇-烯点击反应制备的PDLC薄膜及其性能（2018YFB0703702）",
      "description": "基于硫醇-烯点击反应制备的PDLC薄膜，研究了对聚合过程中光照强度、聚合时间等因素对PDLC薄膜电光性能的影响",
      "type": "object",
      "properties": {
        "样品名": {
          "type": "string"
        },
        "紫外光强对PDLC薄膜性能的影响": {
          "type": "object",
          "properties": {
            "样品的材料配比和聚合条件": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "TTMP": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "TAC": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "E1": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "SCL1717": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "光引发剂Irgacure651": {
                    "type": "string"
                  },
                  "紫外光强": {
                    "type": "number",
                    "description": "Unit: mW/cm2"
                  },
                  "光照时间": {
                    "type": "number",
                    "description": "Unit: s"
                  }
                },
                "additionalProperties": false
              }
            },
            "聚合物网络形貌": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "Image reference"
              }
            }
          },
          "additionalProperties": false
        },
        "硫醇单体官能度对PDLC薄膜性能的影响": {
          "type": "object",
          "properties": {
            "样品成分组成及聚合条件": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "TTMP": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "PTMP": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "DHMP": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "TAC": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "E1": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "SCL1717": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "光引发剂Irgacure651": {
                    "type": "string"
                  },
                  "紫外光强": {
                    "type": "number",
                    "description": "Unit: mW/cm2"
                  }
                },
                "additionalProperties": false
              }
            },
            "聚合物网络形貌": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "Image reference"
              }
            }
          },
          "additionalProperties": false
        },
        "交联剂含量对PDLC薄膜性能的影响": {
          "type": "object",
          "properties": {
            "样品组成成分及聚合条件": {
              "type": "array",
              "items": {
                "type": "object",
                "properties": {
                  "TTMP": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "Capcure 3-800": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "TAC": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "E1": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "SLC1717": {
                    "type": "number",
                    "description": "Unit: wt.%"
                  },
                  "光引发剂Irgacure651": {
                    "type": "string"
                  },
                  "紫外光强": {
                    "type": "number",
                    "description": "Unit: mW/cm2"
                  }
                },
                "additionalProperties": false
              }
            },
            "聚合物网络形貌": {
              "type": "array",
              "items": {
                "type": "string",
                "format": "uri-reference",
                "description": "Image reference"
              }
            }
          },
          "additionalProperties": false
        }
      },
      "additionalProperties": false,
      "required": [
        "样品名"
      ]
    },
    "schema_constraints": {
      "identifier": "样品名"
    }
  },
  {
    "template_id": "4149",
    "domain": "organic-polymer",
    "category": 58,
    "schema_doc": {
      "$schema": "https://json-schema.org/draft/2020-12/schema",
      "title": "液晶基量子点膜的制备与检测",
      "description": "液晶基量子点膜的制备与检测",
      "type": "object",
      "properties": {
        "制备": {
          "type": "string"
        },
        "TiO2纳米粒子表面修饰合成路线": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "液晶/聚合物/TiO2的量子点薄膜的制备": {
          "type": "string"
        },
        "紫外单体、光引发剂和硅烷偶联剂的化学结构式": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "液晶E8组分的化学结构式及质量比": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "样品组分": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "检测": {
          "type": "string"
        },
        "光致荧光光谱": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "不同TiO2负载量的/液晶/高分子/TiO2体系量子点薄膜的电控光致荧光光谱": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        },
        "剪切力-位移曲线": {
          "type": "array",
          "items": {
            "type": "string",
            "format": "uri-reference",
            "description": "Image reference"
          }
        }
      },
      "additionalProperties": false,
      "required": [
        "制备",
        "检测",
        "光致荧光光谱",
        "不同TiO2负载量的/液晶/高分子/TiO2体系量子点薄膜的电控光致荧光光谱"
      ]
    },
    "schema_constraints": {
      "identifier": "制备"
    }
  }
]
$rq4_jsonschema$::jsonb);

CREATE SCHEMA IF NOT EXISTS dcql_rq4_jsonschema;

CREATE TABLE IF NOT EXISTS dcql_rq4_jsonschema.template_library (
    template_id text PRIMARY KEY,
    domain text NOT NULL CHECK (domain IN ('stainless-steel', 'organic-polymer')),
    category integer,
    schema_doc jsonb NOT NULL CHECK (
        jsonb_typeof(schema_doc) = 'object'
        AND schema_doc ? '$schema'
        AND schema_doc->>'$schema' = 'https://json-schema.org/draft/2020-12/schema'
    ),
    schema_constraints jsonb NOT NULL
);

INSERT INTO dcql_rq4_jsonschema.template_library
    (template_id, domain, category, schema_doc, schema_constraints)
SELECT item->>'template_id', item->>'domain',
       (item->>'category')::integer, item->'schema_doc', item->'schema_constraints'
FROM rq4_jsonschema_input
ON CONFLICT (template_id) DO NOTHING;

DO $verify_input$
BEGIN
    IF (SELECT count(*) FROM dcql_rq4_jsonschema.template_library) <> 60 OR EXISTS (
        SELECT 1
        FROM rq4_jsonschema_input AS input
        LEFT JOIN dcql_rq4_jsonschema.template_library AS stored ON stored.template_id = input.item->>'template_id'
        WHERE to_jsonb(stored) IS DISTINCT FROM input.item
    ) THEN
        RAISE EXCEPTION 'The PostgreSQL JSON Schema library differs from the 60-template snapshot';
    END IF;
END
$verify_input$;

COMMIT;
