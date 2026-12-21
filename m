Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869084;
	b=1rZvZgIgSB2wn0AWoa20D2uKYYdhQ5d2GHXiBge0W2+ATz7v3Bnku/KxMjtadVGU8AB8
	 tscaFMvNgk+IYmyQzMcqAKIQ1SI6lzdPb7hBiwjZaRFzIRjsoN1sRCFcctHlW1/Hz4FG/
	 zDOw1PFdRKiJ70whewva339igB50VzFqZI07jBJMhH5Px7f4eguI3RZQxFS/rrwWK7rPQ
	 GXp05deYsSgoTlE4Gk8R4Yuvm67qWxFlWl5JaynRMAVWT78zGReC2dg9IILqvK2dr3dTf
	 5TVqaT/Ad2Ac45ngVS12rzR1Bk5RGbYiR4XpUsIwB7384KwCDGjEA5rv2MpCSXV7V5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869084;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ibDZj1kmgiMTcRpIXy1nJNixpDd0hbbB00TdIyjKpsc=;
	b=N1lj0dkEvvoa4yr0pYo5+qLK4N3ubhFa8XvmJ2/k/v+ZKCXlCg8Yis7PzNtOABhiPx5p
	 JunlSSfnSec2D80k2zBfuiB0EBK9WHauEo3SfFcPneMHR5CuATOwFeXMQmnzZfpu9NmwF
	 Hjn9NuhAlPRpUIAQn2rERg/P9r2hc78JjtArM+yLTuFI3b8dLfWCoS7Ph8WoM/l0gJNzq
	 nHJ92s2JlqCVvJP2lGfjvMJNrUP8X8j2vFIe1PWxbJBVyceZeJIBE8tfWWiuMCnzcXFWu
	 YowVLwqeZabPt6uKTBuvU3r3ibpZsGiHVp+tsfpYmsYK6S0/Em/WZ8a0urX6IvvUOcA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pFCOrPTb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14349606A333;
	Mon, 21 Dec 2026 16:04:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=pFCOrPTb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 769321F000DA;
	Mon, 21 Dec 2026 16:04:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869083;
	bh=ibDZj1kmgiMTcRpIXy1nJNixpDd0hbbB00TdIyjKpsc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=pFCOrPTbd/tl4oLNOr57fqZHTZLRTbux0Vt8p+D+0BO72nvSrZa+0E+UrwiV5XODl
	 1P94gLxNusHh9Ph0Jax2zNGV6KsbzM3WrtB+7VdEn26InLxFwEODNRnCriTmVJ+313
	 8f2RrXnNlisALyMC1B7EBugpW4wBwg4nXXMKYpPE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Nikolai Dokutovich <ndokutovich@gmail.com>,
	"Michael S. Tsirkin" <mst@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 254/359] vduse: drop the stale v1 member from vduse_iotlb_entry_v2s doc
Date: Mon, 21 Dec 2026 16:52:34 +0100
Message-ID: <20261221155111.953500541@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Nikolai Dokutovich <ndokutovich@gmail.com>

[ Upstream commit 49b8ffc7fffb8e7e6887055945ad7acb07de6d89 ]

The structure used to embed struct vduse_iotlb_entry as member v1.  The
fields were flattened into vduse_iotlb_entry_v2 later, but the
kernel-doc still lists @v1.

Fixes: ebcff9dacaf2 ("vduse: avoid adding implicit padding")
Signed-off-by: Nikolai Dokutovich <ndokutovich@gmail.com>
Signed-off-by: Michael S. Tsirkin <mst@redhat.com>
Message-ID: <20261129014121.57356-1-ndokutovich@gmail.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/uapi/linux/vduse.h | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/include/uapi/linux/vduse.h b/include/uapi/linux/vduse.h
index b7f8c04a0a444..2fb458ea7ef9c 100644
--- a/include/uapi/linux/vduse.h
+++ b/include/uapi/linux/vduse.h
@@ -298,7 +298,11 @@ struct vduse_iova_info {
 /**
  * struct vduse_iotlb_entry_v2 - entry of IOTLB to describe one IOVA region
  *
- * @v1: the original vduse_iotlb_entry
+ * @offset: the mmap offset on the returned file descriptor
+ * @start: start of the IOVA region
+ * @last: last of the IOVA region
+ * @perm: access permission of the IOVA region
+ * @padding: padding to align @asid
  * @asid: address space ID of the IOVA region
  * @reserved: for future use, needs to be initialized to zero
  *
-- 
2.53.0



