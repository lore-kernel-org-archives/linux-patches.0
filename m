Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436111;
	b=K6GzvZbLEmmMS/B5YxIv9fXE1Dfwb+OMmbbudVc5ZRZ1CY5t/jKwLGGmgpdd0AcJv4oI
	 ClIPYAzn+PdPzwot27Rf6j8WibedgifXauuFBtPitOj1J6LvAwGGwFI5iMyuvYHatxdRH
	 5qGVxM7EYXffO9TpRQpUc3SeZh7ppjyVJDuz85aYWYZafOV3MDYfS7ZA4xuEKmt6ITfRd
	 VyCllV0bStM9LkoFXH42sDEaoJbtCZ7M0RN0vB1QJQvEYXBzE7nd7P/j+StaQzn2FqucG
	 h01uCRH7oi+EFDVdJpSPPVWgXAFpRtcWcRW5hHiLZjHrXyQ6+N8gwOY8aqy1T69MUEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436111;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5MRACsVdn2zzVPntTmenHPEA1y1jf+KGTvQdiOkHRzg=;
	b=pEtuUxvTOAbMlMChfSgjhOfxohUZ2UaZhinrL1b/+EWUXpUJ0cby2kvcMOwpCXNh0Caa
	 Zx97eeMwHdDpqc4DzOl3uXo9wN2mMHCf59NeDrZ4u8H646+RR+atS9CMBWufCaFEpziXG
	 umWItTDs3UA+Rex3MixfSufoIy8G+tAu3o9eCv3iOn5LCpdWogt1b6ksuaFBQGHyWUq2b
	 ZXitdkdOhQn4FD1xdaDf7CtYOpO13k1azI0EmjfC56dFVBfGDfhiIsVAzXl5d8EXvbW2C
	 Gvuy7S+aQyOMG7KY3GrgjOrWPVawY0nVpkg5wGO78YmKer15WKYNX4PrA7FArUjuIBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mCVEkwAM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A327F606A326;
	Wed, 16 Dec 2026 15:48:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mCVEkwAM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0089C1F00936;
	Wed, 16 Dec 2026 15:48:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436111;
	bh=5MRACsVdn2zzVPntTmenHPEA1y1jf+KGTvQdiOkHRzg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mCVEkwAMXN46ZaDFly4llvbc1XGfhZ33Y3wCqRNt5j53mSV+NMWA9XiyciRoxAdEs
	 dTiCI6ZVsEnYa+hhTcwR5drt0gqyzfuPTMwA5pucreuf+x4/DlfXV8rEquPT0lOJmR
	 Y5GtPnKNq94YVdcU9IleX5blg1iQ6Vr9+hsCMmSQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Gupta <ankit6791@gmail.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 7.3 0938/1124] nvme: limit Write Zeroes to 65536 logical blocks
Date: Wed, 16 Dec 2026 15:51:19 +0100
Message-ID: <20261216145406.297306872@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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

From: Ankit Gupta <ankit6791@gmail.com>

commit 49a768272ae1445714efc6ab2b23f9de1398d61e upstream.

With nvme-tcp connected to nvmet-tcp at default settings, the target
reports MDTS 0 and WZSL 0. A 33 MiB Write Zeroes request on a
512-byte-LBA namespace then completes successfully after zeroing only
the first 1 MiB.

The native Write Zeroes command encodes the number of logical blocks
in a zero-based 16-bit field. The namespace queue can advertise a
larger limit, either through the MDTS fallback or through WZSL. In
that case the host truncates the count when building the command and
reports success after zeroing only part of the requested range.

Cap the native Write Zeroes limit at the number of logical blocks the
command can encode. Convert that limit to sectors for each namespace
and retain any smaller controller limit. The DSM deallocation quirk
continues to use its own limit.

Fixes: b94e8cd2e6a9 ("nvme: fix Write Zeroes limitations")
Cc: stable@vger.kernel.org
Signed-off-by: Ankit Gupta <ankit6791@gmail.com>
Reviewed-by: Chaitanya Kulkarni <kch@nvidia.com>
Signed-off-by: Keith Busch <kbusch@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/nvme/host/core.c |   13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

--- a/drivers/nvme/host/core.c
+++ b/drivers/nvme/host/core.c
@@ -2093,6 +2093,16 @@ static void nvme_set_ctrl_limits(struct
 		lim->dma_alignment = 3;
 }
 
+static sector_t nvme_max_write_zeroes_sectors(struct nvme_ns *ns)
+{
+	const size_t nlb_bytes =
+		sizeof_field(struct nvme_write_zeroes_cmd, length);
+	const u64 max_lbas = BIT_ULL(BYTES_TO_BITS(nlb_bytes));
+
+	return min_t(sector_t, ns->ctrl->max_zeroes_sectors,
+		     nvme_lba_to_sect(ns->head, max_lbas));
+}
+
 static bool nvme_update_disk_info(struct nvme_ns *ns, struct nvme_id_ns *id,
 		struct nvme_id_ns_nvm *nvm, struct queue_limits *lim)
 {
@@ -2143,7 +2153,8 @@ static bool nvme_update_disk_info(struct
 	    (ctrl->oncs & NVME_CTRL_ONCS_DSM))
 		lim->max_write_zeroes_sectors = UINT_MAX;
 	else
-		lim->max_write_zeroes_sectors = ctrl->max_zeroes_sectors;
+		lim->max_write_zeroes_sectors =
+			nvme_max_write_zeroes_sectors(ns);
 
 	if (ctrl->dmrsl && ctrl->dmrsl <= nvme_sect_to_lba(ns->head, UINT_MAX))
 		lim->max_hw_discard_sectors =


