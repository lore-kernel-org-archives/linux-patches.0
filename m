Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435201;
	b=02tnlk4xGznIgTz0QX/yHZ2RLxPupJDpCq4xCjlvQI+nVheD+aU7NZxqQpcgG06CHg3B
	 wdB4Zj2mf7sLhFYICZCINxnMmiWwFUpLl1S4aRtnswNmjLBLXFsz4s2CbUalcI5iaNCdr
	 rBjGYm0fpW9EJQRrjOehgt0q0+STXtYD5KnN53WUGfOpBRMhEiyawAN31aXrxsKj/FI83
	 Goc8DT4fo2ec373AuWGKYpIqe8UWH0BjLTjakTrI42V5zgA9q3C7o+JMw/I4WFaYSA0J0
	 6aPwdhqhtdSiklUXFwGvTrRv/qVIEdmAOD1wJO3QBPOdOqhfHgiuf5IcScOLOJFGrbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o/JRXsmeSFZn/h50d3oWHiypKC3MPfXZ08tkfBYATTg=;
	b=L0OKGXF/uEC7KLfm67QNKZVpnVsjZfhy/1mK2f7Q8LtJXtQC+Ruj3dL66Ew9L/ZTp7MY
	 WaCE1G9M4y36QjDQBVTd0/EqTf2196RhMS/pQWJttllHwOV1/sLbAZ3aas59W+Bna6Itp
	 JACBZZs1ruMZ9AG4V13pVX9/2EVjmMJOunR7OjxNBPloFfPdGErxfZQHnDeEhRJiIHx1H
	 H1PK2SI2UUtidcZBWsHJzG/0pTvBMxMl+mG2V8DVVTSdSRHN5BIWUzj7Swd2jFpUBsx5I
	 YqUJ3o3gdE1otHkQe/ye5fGKdYsRcKu0C04tNPKBLzweeuOfwHgxfgkP+opS21iE/9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sNpp1MfS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38D04606A320;
	Wed, 16 Dec 2026 15:33:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=sNpp1MfS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 632D91F00936;
	Wed, 16 Dec 2026 15:33:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435201;
	bh=o/JRXsmeSFZn/h50d3oWHiypKC3MPfXZ08tkfBYATTg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=sNpp1MfSsA6uEXuZNK9J1gQLIUi3//YUawxckFDkt9DvGUs9u3JOIYB75nOBQx32f
	 UezX92QKlMTmx/Y6z9+6mIXk+p33vkQpsB9vq7aS4P3UueJzyU1io8tbQ7kq/1G5ej
	 SkIDhL3RJKIgojZ+EEyCpR/HZx4H0DxtCPlaQDlo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kalesh Singh <kaleshsingh@google.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	SJ Park <sj@kernel.org>,
	"Gustavo A. R. Silva" <gustavoars@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Christopher Li <chrisl@kernel.org>,
	Kairui Song <kasong@tencent.com>,
	Kemeng Shi <shikemeng@huaweicloud.com>,
	Nhat Pham <nphamcs@gmail.com>,
	Baoquan He <baoquan.he@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Youngjun Park <youngjun.park@lge.com>,
	android-mm@google.com,
	"Gustavo A. R. Silva" <gustavo@embeddedor.com>
Subject: [PATCH 7.3 0577/1124] mm: swap: make swap_header badpages a flexible array
Date: Wed, 16 Dec 2026 15:45:18 +0100
Message-ID: <20261216145357.016814846@linuxfoundation.org>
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

From: Kalesh Singh <kaleshsingh@google.com>

commit ef6d4a0d79c2841c397f4b60c8a49916a3356044 upstream.

The swap header declares its list of bad pages as a one-element array,
even though the list can fill the rest of the header page.  Since the
kernel is built with -fstrict-flex-arrays=3, the compiler takes that size
literally, so with UBSAN bounds checking, swapon() of a swap area with two
or more bad pages reports an out-of-bounds access:

  UBSAN: array-index-out-of-bounds in mm/swapfile.c:3674:26
  index 1 is out of range for type '__u32[1]' (aka 'unsigned int[1]')

Kernels that trap on UBSAN reports and panic on oops, such as Android GKI
kernels, crash instead.

Declare the list as a flexible array. The layout of the swap header
does not change.

Link: https://patch.msgid.link/20261120061750.2973004-1-kaleshsingh@google.com
Fixes: df8fc4e934c1 ("kbuild: Enable -fstrict-flex-arrays=3")
Signed-off-by: Kalesh Singh <kaleshsingh@google.com>
Signed-off-by: Andrew Morton <akpm@linux-foundation.org>
Reviewed-by: SJ Park <sj@kernel.org>
Reviewed-by: Gustavo A. R. Silva <gustavoars@kernel.org>
Cc: Kees Cook <kees@kernel.org>
Cc: Christopher Li <chrisl@kernel.org>
Cc: Kairui Song <kasong@tencent.com>
Cc: Kemeng Shi <shikemeng@huaweicloud.com>
Cc: Nhat Pham <nphamcs@gmail.com>
Cc: Baoquan He <baoquan.he@linux.dev>
Cc: Barry Song <baohua@kernel.org>
Cc: Youngjun Park <youngjun.park@lge.com>
Cc: <android-mm@google.com>
Cc: "Gustavo A. R. Silva" <gustavo@embeddedor.com>
Cc: <stable@vger.kernel.org> # 6.6.y, 6.12.y, 6.18.y
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

 include/linux/swap.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)
---
 include/linux/swap.h |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/include/linux/swap.h
+++ b/include/linux/swap.h
@@ -135,7 +135,7 @@ union swap_header {
 		unsigned char	sws_uuid[16];
 		unsigned char	sws_volume[16];
 		__u32		padding[117];
-		__u32		badpages[1];
+		__u32		badpages[];
 	} info;
 };
 


