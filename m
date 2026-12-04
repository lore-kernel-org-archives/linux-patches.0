Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386712;
	b=hKexbFCq4r4kEJbooj5Z1/F09r7za+ims4OAvNUWwDBp39s6EQUV2NDEEKelBKIlJIiE
	 UJ9Je2i4m4ZR3eJSOmsCVDZHmCG9tfsaDvgVD1lE5abr9msyCVDBPnfQ/alXvK9Uy5kQ2
	 +eVpONfj/qHjE4gQp+9IIPtlpZkOKCtp0GBuDeV1BVhABXjxlXNNJEch5f6OK6HGhzqYY
	 NzEhtjfdGSLxeu08r0ANsvOwupGirhEPL1XOZhyXtMLCuB1BgqMQP93jbbMKgekI6nWDU
	 EkdXX0r+J+togtnEqb6KBZJuMaZSBD/uIN/YWe38WJb1MUOGF3Z0n2kWhDx4FPyJ+QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386712;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zP/4LyWGOdno5rcvCpiOBcEecYpc5lk1TA2ffrYhUuk=;
	b=mHwLiWG4/4NdfhUzA3ecLX6OI9c63v0bIJqdWzs9+Gykd/crQp1w2eDkHhwTdNMTWgYT
	 drSos9fRrMM44gCg7yJGa+z1ChEyy2k7e+1+s/haMf80exVAlOEpAmV8fPyRRCn6ifASt
	 zSU8I3qKwZK6o4V1SxHsUMmPTvDVj+Yct+t1wFOC9MWnHL1t8htm20ozxRs7t3gm1mNzZ
	 Wsa5D3XqviFvVp8uvO8+/keVgD76JruNrzVU9xIa1CNnGoo6PQKrSaFNzcIdUGu9RnAst
	 moB+pO7XTs+I7jf9dnylQph0wZ22nDiol9KCLNLnTwHQzVkmraD33JZ2qOa9JtBXBDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vnpsow81;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E46D1606A32C;
	Fri,  4 Dec 2026 12:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=Vnpsow81
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 580001F000CE;
	Fri,  4 Dec 2026 12:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386711;
	bh=zP/4LyWGOdno5rcvCpiOBcEecYpc5lk1TA2ffrYhUuk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vnpsow81rTUjcWQ2P4AKwI4IFCYBwqVC+KUvQGLoFx93HIaeNAVEokS1tSKW726Qj
	 td5UTf/Jacu6HavOIDNwArLBfFSe4CUJKzWZG1is4BDtw7fUS3c9PZvSI8KGp6d72Z
	 o8S1yAXh7jKRsLuQ0IKSCJYfPXAQJ/HrPmvCqdYo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Milan P. Gandhi" <mgandhi@redhat.com>,
	"Martin K. Petersen (Oracle)" <mkp@kernel.org>
Subject: [PATCH 6.6 1082/1167] scsi: mpi3mr: Validate reply frame size bounds
Date: Fri,  4 Dec 2026 19:08:29 +0900
Message-ID: <20261204100730.373310290@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

6.6-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Milan P. Gandhi <mgandhi@redhat.com>

commit e550f2b2b4aab4c5f12db89d04d8978ce4ed7b4e upstream.

Firmware provides reply_frame_size in dwords, which the driver multiplies
by 4 to compute facts.reply_sz (u16). If the reported size exceeds U16_MAX
/ 4, the multiplication overflows u16 before assignment, causing
under-allocated DMA reply buffers.

Furthermore, several paths assume a minimal reply frame size:

 - logdata_entry_sz calculations underflow or hit zero when reply_sz <= 20
   bytes, leading to zero-size allocations and divide-by-zero crashes.

 - Unsolicited status descriptors and fixed replies (such as struct
   mpi3_iounit_control_reply, 64 bytes) require at least 16 dwords.

Validate reply_frame_size in mpi3mr_issue_iocfacts() to ensure it is within
[16, U16_MAX / 4] dwords before processing facts data.

Fixes: 824a156633df ("scsi: mpi3mr: Base driver code")
Cc: stable@vger.kernel.org
Signed-off-by: Milan P. Gandhi <mgandhi@redhat.com>
Link: https://patch.msgid.link/20261105122401.266559-1-mgandhi@redhat.com
Signed-off-by: Martin K. Petersen (Oracle) <mkp@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/scsi/mpi3mr/mpi3mr.h    |    1 +
 drivers/scsi/mpi3mr/mpi3mr_fw.c |   18 ++++++++++++++++++
 2 files changed, 19 insertions(+)

--- a/drivers/scsi/mpi3mr/mpi3mr.h
+++ b/drivers/scsi/mpi3mr/mpi3mr.h
@@ -82,6 +82,7 @@ extern atomic64_t event_counter;
 #define MPI3MR_ADMIN_REPLY_Q_SIZE	(4 * MPI3MR_PAGE_SIZE_4K)
 #define MPI3MR_ADMIN_REQ_FRAME_SZ	128
 #define MPI3MR_ADMIN_REPLY_FRAME_SZ	16
+#define MPI3MR_MIN_REPLY_FRAME_SZ_DWORDS	16	/* 64 bytes */
 
 /* Operational queue management definitions */
 #define MPI3MR_OP_REQ_Q_QD		512
--- a/drivers/scsi/mpi3mr/mpi3mr_fw.c
+++ b/drivers/scsi/mpi3mr/mpi3mr_fw.c
@@ -2741,6 +2741,7 @@ static int mpi3mr_issue_iocfacts(struct
 	struct mpi3_ioc_facts_data *facts_data)
 {
 	struct mpi3_ioc_facts_request iocfacts_req;
+	u16 reply_frame_size;
 	void *data = NULL;
 	dma_addr_t data_dma;
 	u32 data_len = sizeof(*facts_data);
@@ -2798,6 +2799,23 @@ static int mpi3mr_issue_iocfacts(struct
 		goto out_unlock;
 	}
 	memcpy(facts_data, (u8 *)data, data_len);
+
+	reply_frame_size = le16_to_cpu(facts_data->reply_frame_size);
+	/*
+	 * Validate reply_frame_size:
+	 * - Must be at least 16 dwords (64 bytes) to accommodate fixed reply
+	 *   structures and avoid underflow/divide-by-zero in logdata sizing.
+	 * - Must not exceed U16_MAX / 4 to prevent integer overflow.
+	 */
+	if (reply_frame_size < MPI3MR_MIN_REPLY_FRAME_SZ_DWORDS ||
+	    reply_frame_size > (U16_MAX / 4)) {
+		ioc_err(mrioc, "Invalid reply_frame_size %u (must be %u..%u dwords)\n",
+			reply_frame_size, MPI3MR_MIN_REPLY_FRAME_SZ_DWORDS,
+			(unsigned int)(U16_MAX / 4));
+		retval = -EINVAL;
+		goto out_unlock;
+	}
+
 	mpi3mr_process_factsdata(mrioc, facts_data);
 out_unlock:
 	mrioc->init_cmds.state = MPI3MR_CMD_NOTUSED;


