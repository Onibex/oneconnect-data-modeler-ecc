* SPDX-License-Identifier: LicenseRef-PolyForm-Strict-1.0.0 OR LicenseRef-PolyForm-Free-Trial-1.0.0
* Copyright (c) 2026 Onibex, LLC. All rights reserved.
*
* Part of Onibex OneConnect Data Modeler for SAP ECC.
* Source-available under PolyForm Strict 1.0.0 / PolyForm Free Trial 1.0.0.
* Commercial licenses: contact@onibex.com - see LICENSE.
*&---------------------------------------------------------------------*
*&  Include           ZONIN_ONI_HIST_SPL_T
*&---------------------------------------------------------------------*

CONSTANTS: c_e TYPE c           VALUE 'E',
           c_a TYPE c           VALUE 'A',
           c_n TYPE c           VALUE 'N',
           c_x TYPE c           VALUE 'X',
           c_s TYPE c           VALUE 'S',
           c_t TYPE c           VALUE 'T'.

TABLES: vbak,
        mara,
        mast,
        crhd,
        bsid,
        bsik,
        afvv,
        mard,
        makt,
        kna1,
        knb1,
        knvv,
        ska1,
        ekko,
        eban,
        vbrk,
        likp,
        afko,
        lfa1,
        lfb1,
        stpo,
        but000,
        mseg,
        mkpf,
        vttk,
        skb1,
        cepc,
        tvkot,
        csks,
        t001,
        t014,
        tgsb,
        tfkb,
        tka01,
        tkeb,
        t001w,
        t499s,
        tspa,
        tvko,
        tvtw,
        tvbur,
        tvkgr,
        t001l,
        t024e,
        t300,
        tvst,
        tvla,
        ttds,
        t399i,
        konh,
        dd02l.



DATA: v_out   TYPE c.


DATA: gt_vbtyp_scontract TYPE zon_trsdsselopt,
      gt_vbtyp_quotation TYPE zon_trsdsselopt,
      gt_vbtyp_sales     TYPE zon_trsdsselopt,
      gt_vbtyp_creditm   TYPE zon_trsdsselopt,
      gt_bstyp_reqquot   TYPE zon_trsdsselopt,
      gt_bstyp_purchase  TYPE zon_trsdsselopt,
      gt_lfart_inbound   TYPE zon_trsdsselopt,
      gt_lfart_outbound  TYPE zon_trsdsselopt,
      gt_open            TYPE zon_trsdsselopt.
