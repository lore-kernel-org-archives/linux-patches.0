Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869852;
	b=l85KBBcMkVOrWzMBzw/aKt24ldz8/j4znfXUECW4Bzve9qfYyH0ne8RZL0aHp4hjQNh+
	 JAZBM7RKw3JHXfWfP++s8UovcbLVyxQz43mzqeToQQFl+R3YDP2pBfS0dH1or3cWovZkp
	 QX/ZYu7qSlFkNLMGGonBMVtVy2WVof0ae1Pz6z/5Ln3U0JatGPCDrOtTeJOR7fVOCtJVU
	 Fo80Ac1VuSrfloMGsb1PHYRXLjIKnWza732kUQsY4f3J6lTG5AxU54pywo3XEymj17Apc
	 tsuB6MBf1CDLPFSkw1Lb8bRuNxbFsxEzTLGaZQPYQ7J1BWf+8UuKuK3JgRcln5PpDBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869852;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9mYsTOivRChxwZPX0junadfcD/NUEd/uziAWYXfXgN8=;
	b=iDK0tKddAoHVjuIGQiykGAUvhbOPlbZ/qonLDsTiR5Ufio7BikAow9h4FRrCpc32An5z
	 kSwyiJurBgWPeDTjeI9HOcG68iIWgYybIL+yDBfteZAHyBih6y0+aPexSEPN9mgWCuCBL
	 vFZO6whj+YZD0cfmwjYPZo4fO2HFpIaagoKz8GbxJN7D1VhGGij2bkW5bptWi2MuJsiqn
	 iyrusXk0T7dl5Thll5dNEUkip/q4hnbwA9sUKArCVZ2kab2FIpf0l8Wrnf1jjTkcEUXlv
	 VqwKdH8JWnoKsFqehD7XzmHhiY7bJJfixvw2hdvFOHp6YGGvqBpmTBeI8oJCcfIKOlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=12vanMpL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97CE0606A681;
	Mon, 21 Dec 2026 16:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=12vanMpL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 01F4C1F000D9;
	Mon, 21 Dec 2026 16:17:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869852;
	bh=9mYsTOivRChxwZPX0junadfcD/NUEd/uziAWYXfXgN8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=12vanMpL5XU7qwdGHh+037WwR4B0dMYnchZXq+njebTzdCYfWrvhIrk0WL/iQxSuJ
	 h1WXJfd2PWdoWPaEACVVWP/mMFKDpCTQmBmRJcnTJBTKeWT2RTiyvZuVewzF3IPpjS
	 +PjUHKQk9NbOzDrmn3xyB/hULujSUDmPbC8l6JZI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	Dave Airlie <airlied@redhat.com>
Subject: [PATCH 6.18 175/336] drm/nouveau/bar: order BAR2 WC writes before the GSP-RM flush read
Date: Mon, 21 Dec 2026 16:51:56 +0100
Message-ID: <20261221155107.402867261@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155103.306125005@linuxfoundation.org>
References: <20261221155103.306125005@linuxfoundation.org>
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

From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

commit 41f000256e9545e9a06aa412cc62e796953ce694 upstream.

With BAR2 mapped write-combining, both BAR2 data writes and the
bar->flushBAR2 read in r535_bar_flush() target WC memory. Callers such
as nv50_instobj_release() only issue wmb() before nvkm_bar_flush(),
which orders stores against stores and does not prevent the WC flush
read from issuing ahead of prior WC writes.

Issue mb() before the flush read in r535_bar_flush() so prior BAR2
writes drain before the read is issued.

Fixes: 4ffab70118f8 ("drm/nouveau/bar: take the GSP-RM flush pointer from the BAR2 io_mapping")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Fixes: 5bf0257136a2 ("drm/nouveau/mmu/r535: initial support")
Link: https://lore.kernel.org/r/20261215193227.60877-4-mohamedahmedegypt2001@gmail.com
Reviewed-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c |    4 ++++
 1 file changed, 4 insertions(+)

--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/bar.c
@@ -42,6 +42,10 @@ r535_bar_flush(struct nvkm_bar *bar)
 		return;
 	}
 
+	/* Ensure prior WC BAR2 writes leave the CPU write-combining buffers
+	 * before the WC flush read is issued. wmb() only orders stores.
+	 */
+	mb();
 	ioread32_native(bar->flushBAR2);
 }
 


