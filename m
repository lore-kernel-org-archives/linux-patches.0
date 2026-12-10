Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910180;
	b=rG91k+FTp98pQ3NiUQt2PUslFT8xKkApsuLrnWkNGgvK1Cn7BX3FFFpqgVZ02M4KkEKH
	 9qHwUKnPyY8bxvKxOi4cMwOvQ+u/m18e+W7olb5aLY1VJC8HPrbnIHV+fmjXT1ExIf0V0
	 ii/gxVBN3Ez2isqnys1OhwWW+z5OSZQPyjLjcu4gEjjRrIRhOXGXXuEcxgpSNCdpBxaeT
	 h5msx8V2R2rkZj9HnXTrTke0gwU6SN1dYzMoODpX518fQocmu5Lx+68FDAsxHcS995+mO
	 6bFE15YFXGEysbjbEgceGt8vrMEiBZ/TLhI0Mcl+ZP4PPjaLvCx7/TvPFDtLKgK1Xog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910180;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=L2h2DEw6NkbRqXGK3qG4MWPc0+sH40xoOorLHsKpfvY=;
	b=mjLhyruF7cxaNTOO0om4boABhhdLkLkI9LJu0XcOiLd16wifq2OeK3g9dKnQPuP2qCEN
	 mh9bIULwRv8unA7zahJzCRukaJW+E+Jm0CtuS0BKkWB8eyu7x6KITdhSaxm2Q9TF2sSom
	 GTQH0fPyVearQ8fGyAHm/XR7sWGocdkjQCh128zTdMTDSk5F8gsgMQ8ZF9dexki4j2AMB
	 9YRu2639QApncR6y2dLIln/azxhI4FhsYfP+QEYd2QlgrrctvimyWD2HbEF5ArEtBYIho
	 pxj7rFG6gT+y6eLNT87yGvP2N6Seg+emNFfXGCuQP8rDFVJV5mL81LpBpgRLrpk7Tlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lzUp5K4q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A3B3606A31A;
	Thu, 10 Dec 2026 13:42:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lzUp5K4q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 304661F00936;
	Thu, 10 Dec 2026 13:42:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796910179;
	bh=L2h2DEw6NkbRqXGK3qG4MWPc0+sH40xoOorLHsKpfvY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lzUp5K4qtkhtK/qQENN3WmSL6OpmdNoxOxKLoLRUvzmG8dNU8Hw/ZOAed3iV4JQsE
	 w6RPhExPQgX2vckCGZzS3rXYN4LaWhwQ9J9CJU9FcSpJZxFinCYost7+wFiz3UbrQK
	 7vd5ojDSmsAbkNxFSC0VLjgTkwNKP26DpsYdooe8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nick Spooner <nicholas.spooner@seagate.com>,
	Niklas Cassel <cassel@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 022/509] ata: libata-scsi: fix REQUESTED MAX LBA field for REMOVE ELEMENT AND TRUNCATE
Date: Thu, 10 Dec 2026 14:32:49 +0100
Message-ID: <20261210134023.857754392@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Nick Spooner <nicholas.spooner@seagate.com>

commit 9016b8b9e80d3d340b4ad83d457501e944834538 upstream.

ata_scsi_remove_element_and_truncate_xlat() copies the REQUESTED CAPACITY
field, req_capacity, to REQUESTED MAX LBA for every block count except 1.

However, SAT-6 specifies that if REQUESTED CAPACITY is greater than one,
the REQUESTED MAX LBA shall be set to REQUESTED CAPACITY minus one, since
the max LBA = count - 1 (see SAT-6 rev2, 9.16.1, Table 74). For example, if
a capacity C > 1 is requested, the capacity ends up one block larger if the
drive can provide C + 1. If the drive can provide C but not C + 1, a
request that should be valid is instead rejected with INVALID FIELD IN CDB
(see ACS-5 rev10, 7.33.3.3).

Modify ata_scsi_remove_element_and_truncate_xlat() to decrement
req_capacity, except when equal to 1 or 0 (rejected if 1, let the device
choose if 0).

Tested by issuing sg_rem_rest_elem on a Seagate drive ST32000NM001F,
firmware db02 and checking the taskfile.

Fixes: db496721cb0d ("ata: libata-scsi: add support for the REMOVE ELEMENT AND TRUNCATE command")
Cc: stable@vger.kernel.org
Signed-off-by: Nick Spooner <nicholas.spooner@seagate.com>
Link: https://lore.kernel.org/r/20261113151929.9586-1-nicholas.spooner@seagate.com
Signed-off-by: Niklas Cassel <cassel@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/ata/libata-scsi.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/drivers/ata/libata-scsi.c
+++ b/drivers/ata/libata-scsi.c
@@ -4920,6 +4920,9 @@ ata_scsi_remove_element_and_truncate_xla
 		return 1;
 	}
 
+	if (req_capacity > 1)
+		req_capacity--;
+
 	id = get_unaligned_be32(&cdb[10]);
 
 	tf->protocol = ATA_PROT_NODATA;


