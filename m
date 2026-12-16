Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797439713;
	b=SnzTqjQNj29dWCE4nA83opjNIxR4jWRX3GeJU9YScwgO1r1a1gu7Y05YP1162Ne6iWNy
	 dKvH0cT6ELvqilfee6WBtvgNDfFksWyktVmjcxBqwb9Ysut+68OpjXikzLau4lQLOyv3l
	 frB2nffe9dSPArPbGnItW2Fz7r50WnsL57zOVJVhdXfO629iy/NPMHrhFM4dQe2AZYVPO
	 W4utH/kxcUa2bmPV6cGvSZShopRFzlzGMbDYO06e3FSRdpmhu1ZBay3QKmCZs/g/01fmL
	 HZaQFj7k4YvBVFtfJneoFnUuLuctqeY/EPXDTAst8B5tDOGuGWWyV3zhvboBtSysrig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439713;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=kZC7uXo7fV9+ViFQ5CrQt5TmT82/rHS/g8tiOshs/DQ=;
	b=zDU3PgN9X6d9xNMl3+Frph+h8Y2VOGJnMsSMCS649moX80/optdmUjKRZE91CvDGSgfD
	 /OxZYtr9pLSboCB/1nyAdMUbUXzUyKGR8i7YIuT7kRLsCkXnAGUoKKHS+WvK5jsRR5W9m
	 PrK4sfWzoaYymMmifm+h8Seri6UCm2POjn63KIEPlDdQGHxi1GW1yBkeaxUB0eJxBsSGB
	 0OTeCH/PHltYbgDyLwbTl8w18Z0Zyh1vxNzmj9kXqujDpra8lmezVjf4FXZVCeOjcdm4j
	 csFotF2GaPD3YttM1cn7RI8cLJ0b7LnWmtteP7c+wghBaLxhnIJ3hCtb9UD+lQhow9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lUOqIeLg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 600AA606A322;
	Wed, 16 Dec 2026 16:48:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lUOqIeLg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AE0051F00936;
	Wed, 16 Dec 2026 16:48:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797439713;
	bh=kZC7uXo7fV9+ViFQ5CrQt5TmT82/rHS/g8tiOshs/DQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lUOqIeLgZJFy0TgGtfjE8eqAnWeu/IK2hrhCsuQ+jyqVzmL+Uq9mY3ivzOcZMU7/e
	 AxWfLBp1DlRRrakxta/gQ9e4wG0cquyeCQAg99BUfjegfRQR+g6ex9MyvGVO8/zVnf
	 6cQJcQVBzN97YVtTxe5kaRyRdHogHYz8ugPrc2u4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ankit Gupta <ankit6791@gmail.com>,
	Chaitanya Kulkarni <kch@nvidia.com>,
	Keith Busch <kbusch@kernel.org>
Subject: [PATCH 6.18 794/986] nvme: limit Write Zeroes to 65536 logical blocks
Date: Wed, 16 Dec 2026 15:50:53 +0100
Message-ID: <20261216145347.951833250@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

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
@@ -2065,6 +2065,16 @@ static void nvme_set_ctrl_limits(struct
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
 		struct queue_limits *lim)
 {
@@ -2108,7 +2118,8 @@ static bool nvme_update_disk_info(struct
 	    (ctrl->oncs & NVME_CTRL_ONCS_DSM))
 		lim->max_write_zeroes_sectors = UINT_MAX;
 	else
-		lim->max_write_zeroes_sectors = ctrl->max_zeroes_sectors;
+		lim->max_write_zeroes_sectors =
+			nvme_max_write_zeroes_sectors(ns);
 
 	if (ctrl->dmrsl && ctrl->dmrsl <= nvme_sect_to_lba(ns->head, UINT_MAX))
 		lim->max_hw_discard_sectors =


