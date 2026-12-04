Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386526;
	b=Tm6YYD+BWX4ZFv+IP4obpKxsYMkLXATQ3EWzTbmHktugj27jfq2UYijA//gJ8EU4poTf
	 pT8kIylR5nBybe88k9uWNyr/j/ZkH8wV/F5VDxPGA3KvBk3mN/d7R+9F7/N0JfntrPqpT
	 5r7hirAZc6KEKDWRQz4Y1B0DmRcpgjUJnT40IHp5djD76xrJDFSaJWZZd18crUwlz+NIF
	 8S4K+oOo4fP62W3iGGzD/FBCHmZFW2uNaI4+MvOgn7geY6d6JhcH2TNIG65BAi8as7riF
	 FuzS3u/IVygCnl9j5z3SdXCQOfBUo46QsjlQvTOtfFzF4bSGOO29yi/vT7F+nZoFRQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386526;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nkJvFxGGpRoexZw5GovRR/5/yUjK0o9Gn+2cjXG0d44=;
	b=kMXC17aw/IdTQ1r/koPTBqI8PynP86gYwcr/+mOrkCP8EvXCw0FPUap02NdCv411MO9P
	 /lRMWvO0tJjpyoFU5ruOVsAb3rlDZDjz9TKXjAyM4WBAPcs/o0oMd+KKRNZLu99+vrA9U
	 XAbEnzMW+NxAxlE55ipfDfPVPeQJ81glTqXlAc3WiH1EYx59QQqo0Y2jdaHCIjEGYlLKv
	 yGiSi9Qlskq1OZaY7lWAy/x1NZEr0QF1n0GknRMne5PqJXyiTcG6T9JXRT4IMRMVJBBTD
	 7rVx6uINLM6Q7WkkCZAbqe4MIqlBPFsda2CQFm/2rGQcx6xOLSnvVnnukEmS3Z8ws3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kmw9r9Tz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F03F606A333;
	Fri,  4 Dec 2026 12:15:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=kmw9r9Tz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07EA41F00934;
	Fri,  4 Dec 2026 12:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386526;
	bh=nkJvFxGGpRoexZw5GovRR/5/yUjK0o9Gn+2cjXG0d44=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=kmw9r9TzRWHaEqj34iA6CH5d9M3r8pDQ0dIzgqEIyX/hUOo/s0iNAcNKgYsl8moW3
	 aAPtgsUO3hPobK/+BHPjQNwraKtGTIlAsVYM43sIX1qdS3mK5LB44VHUmBi5jtBrTa
	 XeJTdXICAgOOEXzHNb75PQuuuPMYOysCpcbKCGWs=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zack Rusin <zack.rusin@broadcom.com>,
	Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Subject: [PATCH 6.6 1000/1167] drm/vmwgfx: bound MKSSTAT lengths before rounding to pages
Date: Fri,  4 Dec 2026 19:07:07 +0900
Message-ID: <20261204100728.257632863@linuxfoundation.org>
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

From: Zack Rusin <zack.rusin@broadcom.com>

commit 9725b0454e65f15ae76788f2004a7ba8b493362a upstream.

vmw_mksstat_add_ioctl rounds the user-supplied 64bit lengths to page
counts before comparing them with the descriptors page arrays. PFN_UP
can wrap for lengths near U64_MAX. On 32bit kernels, storing a large page
count in size_t can also truncate it to a value that passes the checks.

A render-node client can therefore register a descriptor with lengths
that exceed its pinned page arrays, including nonzero lengths with no
backing pages.

Compare each byte length with its page array's capacity before rounding
or narrowing it. Compute those capacities in 64 bits and calculate the
page counts only after all three lengths have passed validation.

Sashiko reported this while reviewing the i386 hypercall changes.

Fixes: 7a7a933edd6c ("drm/vmwgfx: Introduce VMware mks-guest-stats")
Cc: stable@vger.kernel.org
Closes: https://sashiko.dev/#/patchset/4ab10678a8f50053934b62b56af81f881c1d3798.1788414669.git.zack.rusin%40broadcom.com
Signed-off-by: Zack Rusin <zack.rusin@broadcom.com>
Reviewed-by: Maaz Mombasawala <maaz.mombasawala@broadcom.com>
Link: https://patch.msgid.link/20261029215738.3010276-2-zack.rusin@broadcom.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/vmwgfx/vmwgfx_msg.c |   19 +++++++++++++------
 1 file changed, 13 insertions(+), 6 deletions(-)

--- a/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
+++ b/drivers/gpu/drm/vmwgfx/vmwgfx_msg.c
@@ -990,9 +990,12 @@ int vmw_mksstat_add_ioctl(struct drm_dev
 
 	struct vmw_private *const dev_priv = vmw_priv(dev);
 
-	const size_t num_pages_stat = PFN_UP(arg->stat_len);
-	const size_t num_pages_info = PFN_UP(arg->info_len);
-	const size_t num_pages_strs = PFN_UP(arg->strs_len);
+	const u64 max_stat_len = (u64)MKS_GUEST_STAT_INSTANCE_MAX_STAT_PPNS * PAGE_SIZE;
+	const u64 max_info_len = (u64)MKS_GUEST_STAT_INSTANCE_MAX_INFO_PPNS * PAGE_SIZE;
+	const u64 max_strs_len = (u64)MKS_GUEST_STAT_INSTANCE_MAX_STRS_PPNS * PAGE_SIZE;
+	size_t num_pages_stat;
+	size_t num_pages_info;
+	size_t num_pages_strs;
 	long desc_len;
 	long nr_pinned_stat;
 	long nr_pinned_info;
@@ -1016,11 +1019,15 @@ int vmw_mksstat_add_ioctl(struct drm_dev
 	if (!arg->description)
 		return -EINVAL;
 
-	if (num_pages_stat > ARRAY_SIZE(pdesc->statPPNs) ||
-		num_pages_info > ARRAY_SIZE(pdesc->infoPPNs) ||
-		num_pages_strs > ARRAY_SIZE(pdesc->strsPPNs))
+	if (arg->stat_len > max_stat_len ||
+	    arg->info_len > max_info_len ||
+	    arg->strs_len > max_strs_len)
 		return -EINVAL;
 
+	num_pages_stat = PFN_UP(arg->stat_len);
+	num_pages_info = PFN_UP(arg->info_len);
+	num_pages_strs = PFN_UP(arg->strs_len);
+
 	/* Find an available slot in the mksGuestStats user array and reserve it */
 	for (slot = 0; slot < ARRAY_SIZE(dev_priv->mksstat_user_pids); ++slot)
 		if (!atomic_cmpxchg(&dev_priv->mksstat_user_pids[slot], 0, MKSSTAT_PID_RESERVED))


