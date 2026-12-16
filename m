Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435867;
	b=watVexApATLaVCixqQ20z44M89nvtcBtosJMzz7uftkO3x4faxZDd+EeObO8BdCmGlM6
	 uHBDrD9TOLjXmTfrS8ODsudt0VHJUvk3OBxdlW0O3BDlQPgiwfY90nIIQxJNmhPSzsPYz
	 8s3CG939OOF05fccIifKc+5/8fiG+/dNXP/ctANmPYXrXq7eRSw4gkjUcWQ0JfeoOGecF
	 IEL9sO5EYkoIB0UhFLcdqeDMWIYetgH+fLv/+aB7DABIqNmuENVvFIcf/xR3cp5Rb7MSD
	 EJRZrSzluuXloyzO4HvL5H3dxbaZ99SaCi90lG97T/bipt/uY4vnIapXXmof6zYHdzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=qc/X73d4l8R0HXg7OMXF8aFXr9bfSFwC+ul84AKqrJ8=;
	b=05MwD4uyw7UEp8bpqSwq4hNJcaxD7LlX1+HQW3HKMqW0wQggYWQp3cfYrlNLjW2h0xew
	 8sWO9xiIVF1i6y1jsnm5GtK7w57ClZV0SBdph1JmP+iMdxfBpA0DCHEvUKi8S+0I620zM
	 UXQiNHSNmXzI64rVS4WGkbE9ibraIsxxtlB3G9hCO+JvmecDZ3AWYY9OeFoeWfXJrALJB
	 oe17jqbrXa4JHFvBghcMpKNV+mVx3KUvndSYHb2MFP/qAW9MTRZODDUmmnrCoVVwUcjcE
	 iBk203DsS8cKd3XmlaxYtcLvYTxY0S1vhPFG9TKhu5FlVyu7UGPpVD6tR6S9R5UYNwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DGntiNgk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E66B606A32E;
	Wed, 16 Dec 2026 15:44:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=DGntiNgk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F29CB1F01567;
	Wed, 16 Dec 2026 15:44:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435867;
	bh=qc/X73d4l8R0HXg7OMXF8aFXr9bfSFwC+ul84AKqrJ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=DGntiNgkqjCGAlDmwCr+2963MQeL2VOaHqYumOsqdlgBpGGfzfrScV1D12qP086zd
	 Or9ONGGv1ev2VdWv6edzH0ILKYUqrj3/LQjJkj1Ya6DcF8+qGiBHzME3+KSIrBUr+s
	 KI8wr44AYVJZ2Zej1WMTGPPpBdP1G+pgC6yXq3+8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Imre Kaloz <kaloz@kernel.org>
Subject: [PATCH 7.3 0851/1124] firewire: ohci: retry page batch allocation in ar_context_init()
Date: Wed, 16 Dec 2026 15:49:52 +0100
Message-ID: <20261216145404.152931044@linuxfoundation.org>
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

From: Imre Kaloz <kaloz@kernel.org>

commit 82d9180bdd384e36dc77c1700ab2f1dd18782a9d upstream.

alloc_pages_bulk() may return fewer pages than requested, e.g. a single
page when the per-cpu page lists are not used on a CONFIG_SMP=n kernel
since commit a373f371166d ("mm/page_alloc: effectively disable pcp with
CONFIG_SMP=n"). ar_context_init() treats any short count as failure, so
the probe fails with -ENOMEM there.

Call alloc_pages_bulk() again until the array is filled, and fail only
when a call makes no progress.

Cc: stable@vger.kernel.org # v7.1
Fixes: f2ae92780ab9 ("firewire: ohci: split page allocation from dma mapping")
Signed-off-by: Imre Kaloz <kaloz@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/firewire/ohci.c |   10 +++++++++-
 1 file changed, 9 insertions(+), 1 deletion(-)

--- a/drivers/firewire/ohci.c
+++ b/drivers/firewire/ohci.c
@@ -862,7 +862,15 @@ static int ar_context_init(struct ar_con
 	// Retrieve noncontiguous pages. The descriptors for 1394 OHCI AR DMA contexts have a set
 	// of address and length per each. The reason to use pages is to construct contiguous
 	// address range in kernel virtual address space.
-	unsigned long nr_populated = alloc_pages_bulk(GFP_KERNEL | GFP_DMA32, AR_BUFFERS, pages);
+	// A single call may return fewer pages than requested, e.g. when the per-cpu page lists
+	// are unavailable. Call again until the array is filled, or no progress is made.
+	unsigned long nr_populated = 0;
+	unsigned long last;
+
+	do {
+		last = nr_populated;
+		nr_populated = alloc_pages_bulk(GFP_KERNEL | GFP_DMA32, AR_BUFFERS, pages);
+	} while (nr_populated != AR_BUFFERS && nr_populated != last);
 
 	if (nr_populated != AR_BUFFERS) {
 		release_pages(pages, nr_populated);


