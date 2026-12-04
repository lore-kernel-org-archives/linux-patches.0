Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381161;
	b=ZDgr7035zoPcjRZ4swU+QQ9f12n6kWOuF2eroYuNEd/lax2be4+kmFQ80WdIy1l0d8Gl
	 /C458/WglX8PD1avkq3ipKsIOt7DjECkFtZvMnB60TOeFgGYniFMMztjajOMFrfwtCrY9
	 5sFNcJTIAz9JMz3GzTTqpMHsl3r22Fjp0VUZIsiUf17q296Hvhn+GR/BKfre5yOK4vOaZ
	 chrGMartLpdg/Oz+bW0PhBYVImrjGnJuyUYdAs6QcRD8Mvcll7DxVSgMiMkBnuWOgL+S/
	 bAUscC1C1RGBjtImBtQA1qCVkHAKl4g/W0D4L2t4C1bONeaU1KjuQ6Z1Qibge+tCo2g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381161;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=olENZrm6SbL4pNMd0Hr7ewzxW1kOQLx+rFaxHfltl+g=;
	b=K32zgG3uYoldMnou9SXXJKi/bKrDBtQ+ri7AwL0Zs33mlWaBlQwyySQ+jX8bQbqSrMXC
	 mY/vzOVhoTofSk6gJk6CoFZp8PtDrchTIkMADEdqDLaxCapz5qVtmzNLj2xu2caLXtjay
	 +siBV2ymUILswcPAswtDQTwSjD6eAPAljr2FrKz7cP+//mqz1yvDTbQ+5K7kIqae5M9LU
	 DBMYZ3V5nW+cZdpA7K0xrpisYXZesCQtjWNr/rOdmEoW65WowtBT4YI0Y7ZEgYxB+Q5Lx
	 KK7q9TVTxvMxbh2p0YhpAfIqzMZfqk3sIeklg373kP6Zg0N//fxYHlWq4dfYMeu2VZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CY8LlsKL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 499A6606A32F;
	Fri,  4 Dec 2026 10:46:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=CY8LlsKL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B85EE1F000C2;
	Fri,  4 Dec 2026 10:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381161;
	bh=olENZrm6SbL4pNMd0Hr7ewzxW1kOQLx+rFaxHfltl+g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CY8LlsKLRHFrtJsUdh0awZSF1N21bpTnsm8xlbOk2EON7/HBkdtneLP1EgQsDpUgs
	 28VLpszLmaXQBPK6OeC5mUl1wbhfsqNVNIT2rnFMTwlJUKGAsehb1AOIV/uwMdGJOZ
	 sq/SeZdxXTd9dn7WfdBrCN0Yz9HEUsfSGmmHIQlQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+4a4f9998e2b4b490@bugs.sh,
	Boyan Liu <yymhvert@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 7.3 586/742] scsi: sd_zbc: Cap zone report count by buffer size
Date: Fri,  4 Dec 2026 19:07:30 +0900
Message-ID: <20261204100650.696304566@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
User-Agent: quilt/0.69
X-stable: review
X-Patchwork-Hint: ignore
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

7.3-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Boyan Liu <yymhvert@gmail.com>

commit 612293fb469c81408829e6325bae25725968986f upstream.

sd_zbc_report_zones() limits descriptor parsing to the requested zone
count and the device-reported ZONE LIST LENGTH, but not to the number of
descriptors that fit in the allocated report buffer. A malicious or
malfunctioning device can report an oversized length and cause
out-of-bounds reads while the descriptors are parsed:

    BUG: KASAN: slab-out-of-bounds in sd_zbc_report_zones (drivers/scsi/sd_zbc.c:256)
    Read of size 8 at addr ffff88802c8d2610 by task kworker/u8:2/37
    Call Trace:
     sd_zbc_report_zones (drivers/scsi/sd_zbc.c:256)
     blk_revalidate_disk_zones (block/blk-zoned.c:2354)
     sd_zbc_revalidate_zones (drivers/scsi/sd_zbc.c:566)
     sd_revalidate_disk (drivers/scsi/sd.c:3898)
     sd_probe (drivers/scsi/sd.c:4101)

Cap the descriptor count with min3() over the remaining requested zones,
the device-reported count, and max_in_buf derived from buflen. This
matches nvme_ns_report_zones() and preserves iteration over reports that
require multiple commands. Use shared constants for the REPORT ZONES
header and zone descriptor sizes.

[mkp: define constants]

Fixes: d41003513e61 ("block: rework zone reporting")
Cc: stable@vger.kernel.org
Reported-by: co+4a4f9998e2b4b490@bugs.sh
Signed-off-by: Boyan Liu <yymhvert@gmail.com>
Link: https://patch.msgid.link/20261028061651.110435-1-yymhvert@gmail.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/sd_zbc.c     |    9 +++++++--
 include/scsi/scsi_proto.h |    3 +++
 2 files changed, 10 insertions(+), 2 deletions(-)

--- a/drivers/scsi/sd_zbc.c
+++ b/drivers/scsi/sd_zbc.c
@@ -222,7 +222,7 @@ int sd_zbc_report_zones(struct gendisk *
 {
 	struct scsi_disk *sdkp = scsi_disk(disk);
 	sector_t lba = sectors_to_logical(sdkp->device, sector);
-	unsigned int nr, i;
+	unsigned int nr, i, max_in_buf;
 	unsigned char *buf;
 	u64 zone_length, start_lba;
 	size_t offset, buflen = 0;
@@ -241,13 +241,18 @@ int sd_zbc_report_zones(struct gendisk *
 	if (!buf)
 		return -ENOMEM;
 
+	max_in_buf = (buflen - ZBC_REPORT_ZONES_HEADER_SIZE) /
+		ZBC_ZONE_DESCRIPTOR_SIZE;
+
 	while (zone_idx < nr_zones && lba < sdkp->capacity) {
 		ret = sd_zbc_do_report_zones(sdkp, buf, buflen, lba, true);
 		if (ret)
 			goto out;
 
 		offset = 0;
-		nr = min(nr_zones, get_unaligned_be32(&buf[0]) / 64);
+		nr = min3(nr_zones - zone_idx,
+			  get_unaligned_be32(&buf[0]) / ZBC_ZONE_DESCRIPTOR_SIZE,
+			  max_in_buf);
 		if (!nr)
 			break;
 
--- a/include/scsi/scsi_proto.h
+++ b/include/scsi/scsi_proto.h
@@ -422,6 +422,9 @@ enum zbc_zone_reporting_options {
 
 #define ZBC_REPORT_ZONE_PARTIAL 0x80
 
+#define ZBC_REPORT_ZONES_HEADER_SIZE	64
+#define ZBC_ZONE_DESCRIPTOR_SIZE	64
+
 /* Zone types of REPORT ZONES zone descriptors */
 enum zbc_zone_type {
 	ZBC_ZONE_TYPE_CONV		= 0x1,


