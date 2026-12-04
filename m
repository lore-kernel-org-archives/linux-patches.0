Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389518;
	b=pdSqeZCtnMJlfEGVeiqld1+O99pqWc/9sAaUA6CcVIb2NEY/k2L/aO1Mg7+1zWW9DynN
	 5gKJvthXW7Wutgmj5mTY4LhFIzG0kfbPQcXjO5XODdLHCwjQeNGJDDnN4lMQc6g3B87GS
	 BiLBir02AHoGLkGFKLFV5nIwwpFtWIapSX63A2+pP4Qv3liBBTLonzv0nymoT1ghYRe1k
	 Hom5ZNG/V9QLk8jencOXOLE485HkqfvdmpvKgx/YMrHcqsD92Dg+0hEoRX9uRGZPP+t2G
	 d5GHsNT9iSnoeo6o8Zo1mz3rF/ye7leIbmIO/83qyfFeimOX68IaIOlz3d3KOwYR49g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389518;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=YkAlsqCiLUPySUdcjvYI+bc4sVXMMvugARsR+nxee5A=;
	b=RKiXFPtYUWSG1hHO5zIGFBAllP9LAetgHqbAq2YKSUzlGxp26OSuJJShnovagNQEKgZf
	 nq5Pm0zfYrs3Qdt85z2W3Tn1GMmbJVZqfF2oX8DJXxRFB0IL5UkEcBGfBcZLlA1k3Oo/U
	 zwIY4EpnJsnwlVNLTkZfk2+nqLxM3A25+25X772Fb9byJGrl/tw2g8jmlg6uTOeNHQGNV
	 g9JZ9WfMAr3X83T3UGz6oY/LLkqISby+ItNul2jQhkElGk99IKWuZxfcGD1Dvq94/rHB1
	 16CjxkhtGcQdRszWsUaAmOjdUa6J/afhT/1jwPt5AaxbVp1nbaEkJsVRGpRNRZU5irA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="THzhvKL/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD1BA606A322;
	Fri,  4 Dec 2026 13:05:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=THzhvKL/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58A371F0092C;
	Fri,  4 Dec 2026 13:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389518;
	bh=YkAlsqCiLUPySUdcjvYI+bc4sVXMMvugARsR+nxee5A=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=THzhvKL/gOhlYa/w8YVxaQTP+cdmRDWNbsabeVUeGQbiKnkfx7fyAZRcqBdckRAFy
	 H685glSYeVBaLJtnGL52cEFy72kBKAMubz8jsJbJaYmFZarpeTbJ5kbHtjsFpBMQ5B
	 HpSRmhltmxAvMRzlNg04pjpAcQKLUfZtMrBaGFhI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	co+4a4f9998e2b4b490@bugs.sh,
	Boyan Liu <yymhvert@gmail.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.1 0982/1059] scsi: sd_zbc: Cap zone report count by buffer size
Date: Fri,  4 Dec 2026 19:08:33 +0900
Message-ID: <20261204100709.439931450@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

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
@@ -256,7 +256,7 @@ int sd_zbc_report_zones(struct gendisk *
 {
 	struct scsi_disk *sdkp = scsi_disk(disk);
 	sector_t lba = sectors_to_logical(sdkp->device, sector);
-	unsigned int nr, i;
+	unsigned int nr, i, max_in_buf;
 	unsigned char *buf;
 	u64 zone_length, start_lba;
 	size_t offset, buflen = 0;
@@ -275,13 +275,18 @@ int sd_zbc_report_zones(struct gendisk *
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
@@ -302,6 +302,9 @@ enum zbc_zone_reporting_options {
 
 #define ZBC_REPORT_ZONE_PARTIAL 0x80
 
+#define ZBC_REPORT_ZONES_HEADER_SIZE	64
+#define ZBC_ZONE_DESCRIPTOR_SIZE	64
+
 /* Zone types of REPORT ZONES zone descriptors */
 enum zbc_zone_type {
 	ZBC_ZONE_TYPE_CONV		= 0x1,


