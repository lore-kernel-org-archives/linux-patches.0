Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.137.202.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796106417;
	b=1WQ5p7BI+EIhFUWupKZis6LPfwzxFashdyA8w8BfT8HS97kBpuLxKsKeNDSToAQ+zlxZ
	 d3LWF4v1rOKLR18hYhcbbCubMk/jugAqnDsBzmfF0UHTASh/CQ6HERQQISPLOh9TdlMAx
	 X8DtXrAGz25lhaixP4ZPt3hVaXPzWxRcagITSQWJp40BRC1acKor9HKMVGX9xruREVPvx
	 okpowRX0/QN4ouQlQW85TrEiShWztv5rK9m4qX643uk4cu7yRxycVDL93idWSF0HtWmIW
	 1+iDj8HKm5OLPJ51egpQG+Ou/9uHQu9jW1lkmGTaUQQ3LALI/FFcrtXFKV2rIdqdu1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796106417;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=lX6uqWLmMlOsdYzDIflSd2bKGE/H7DzEmM2XSerdAOM=;
	b=d9bw6uUyRrXqissjdzs2iq7jE1aklNl2UhWBln0bXDqIFug059xIprH/J8ShxNMm1R7F
	 xecH3osQENZUp8CXqjB9/gVlcNNvMoTYAiSo/jsr9PQ5ipQzPmUnQt25mTrcYJksGs8Pj
	 AxSaiIEGEKMTFEib1n67FgSX32e5cu9mVC6WyjmdBwj5w+XUN8wZ4wOzi4mFRSZQpR4FU
	 35MRBofU+HgudlEa3tsMQ20UnhbhrmhyB/Ra4VjETwlUCTe/Facdr8v+jh7XZMmHm3GUC
	 jA4obAeIF385eNSvzsOdB9PiGG1mH8f4zzqevxu2tP+tEKSJ0lUX/GFbPB6lVF974+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mmk0iUr4;
	arc=none smtp.remote-ip=198.137.202.133
Received: from bombadil.infradead.org (bombadil.infradead.org [198.137.202.133])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99015606A31A;
	Tue,  1 Dec 2026 06:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99015606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=Mmk0iUr4
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
	Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
	Content-ID:Content-Description:In-Reply-To:References;
	bh=lX6uqWLmMlOsdYzDIflSd2bKGE/H7DzEmM2XSerdAOM=; b=Mmk0iUr4UeS6XYVK9C5RBp6SEn
	3PHn4SlAOaudeZz9JZYwOP1XtM11hI2+2jXJFTCn5iFOvTZU0HHmtYOLZTaCjBCgDXFcIk67W6Ppl
	ddFaxRGjTrcKH6lDMkIv1/eUl0UM1g8SKSOTcdxLfzcGXbrJrUcke4TwvYXCviKsby2hgtFyGmNgQ
	bsoj8Oifvueshq6HTi15yMxzdb47Aai/jkMG3SjCKRM3xqaxMwOAvkW+vSvvu+GXV5sDAoNfhLYJo
	WjZbBHHzRci8pUigU0ii+R4Uym28EDvKsp8Pk1hBMVkqa50VX22DRWc4vzjipIsLRT7Dh2MpHINCl
	4H67MtxQ==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
	by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xYHKJ-00000006nSE-4125;
	Tue, 01 Dec 2026 06:26:56 +0000
From: Randy Dunlap <rdunlap@infradead.org>
To: patches@lists.linux.dev
Cc: Randy Dunlap <rdunlap@infradead.org>,
	Hans de Goede <hansg@kernel.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	platform-driver-x86@vger.kernel.org
Subject: [PATCH] platform/x86: int1092: intel_sar.h: fix kernel-doc warnings
Date: Mon, 30 Nov 2026 22:26:53 -0800
Message-ID: <20261201062655.633588-1-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Convert 4 structures to kernel-doc format and remove one excess struct
member comment.

Fixes these warnings:
Warning: drivers/platform/x86/intel/int1092/intel_sar.h:18 This comment
 starts with '/**', but isn't a kernel-doc comment.
 * Structure wwan_device_mode_info - device mode information
Warning: drivers/platform/x86/intel/int1092/intel_sar.h:34 This comment
 starts with '/**', but isn't a kernel-doc comment.
 * Structure wwan_device_mode_configuration - device configuration
Warning: drivers/platform/x86/intel/int1092/intel_sar.h:48 This comment
 starts with '/**', but isn't a kernel-doc comment.
 * Structure wwan_supported_info - userspace datastore
Warning: drivers/platform/x86/intel/int1092/intel_sar.h:63 This comment
 starts with '/**', but isn't a kernel-doc comment.
 * Structure wwan_sar_context - context of SAR
Warning: drivers/platform/x86/intel/int1092/intel_sar.h:84 Excess struct
 member 'sar_kobject' description in 'wwan_sar_context'

Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
---
Cc: Hans de Goede <hansg@kernel.org>
Cc: Ilpo Järvinen <ilpo.jarvinen@linux.intel.com>
Cc: platform-driver-x86@vger.kernel.org

 drivers/platform/x86/intel/int1092/intel_sar.h |    9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

--- linux-next-20261130.orig/drivers/platform/x86/intel/int1092/intel_sar.h
+++ linux-next-20261130/drivers/platform/x86/intel/int1092/intel_sar.h
@@ -16,7 +16,7 @@
 #define TOTAL_DATA 4
 
 /**
- * Structure wwan_device_mode_info - device mode information
+ * struct wwan_device_mode_info - device mode information
  * Holds the data that needs to be passed to userspace.
  * The data is updated from the BIOS sensor information.
  * @device_mode: Specific mode of the device
@@ -32,7 +32,7 @@ struct wwan_device_mode_info {
 };
 
 /**
- * Structure wwan_device_mode_configuration - device configuration
+ * struct wwan_device_mode_configuration - device configuration
  * Holds the data that is configured and obtained on probe event.
  * The data is updated from the BIOS sensor information.
  * @version: Mode configuration version
@@ -46,7 +46,7 @@ struct wwan_device_mode_configuration {
 };
 
 /**
- * Structure wwan_supported_info - userspace datastore
+ * struct wwan_supported_info - userspace datastore
  * Holds the data that is obtained from userspace
  * The data is updated from the userspace and send value back in the
  * structure format that is mentioned here.
@@ -61,7 +61,7 @@ struct wwan_supported_info {
 };
 
 /**
- * Structure wwan_sar_context - context of SAR
+ * struct wwan_sar_context - context of SAR
  * Holds the complete context as long as the driver is in existence
  * The context holds instance of the data used for different cases.
  * @guid: Group id
@@ -69,7 +69,6 @@ struct wwan_supported_info {
  * @reg_value: regulatory value
  * Regulatory 0: FCC, 1: CE, 2: ISED
  * @sar_device: platform_device type
- * @sar_kobject: kobject for sysfs
  * @supported_data: wwan_supported_info struct
  * @sar_data: wwan_device_mode_info struct
  * @config_data: wwan_device_mode_configuration array struct
