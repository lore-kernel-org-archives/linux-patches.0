Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916827;
	b=Vq5koLByp1Opp00miHiJS7jAsQTv3adnUDofKZJcya4AxLQahZPvG74yp6A5TJ+oaj5o
	 Bt+WjgA7aA4ECtorZgvATIV0tik01Ifjcrsbdd71ywJnUF4j3sCsy18AYolMTGfCPJC22
	 d/Rn97wYCXJrYQiDIUX9ppmOn7PnpbOCDobel5zLa4v8mT5QeVZdULRJB9y7VvmQTjTBP
	 /aRE4fn2SAH7NIwpOzecs5glh4I8o2Uanb3Z3aZtnrfLzfJ2szJMgDeZEU73zVJW9i0Zq
	 dMcspSYBaqn4AGd0iyJXMK5hwGwrlwUVMLJFpZPmjNAvNPPyRkS5PQr/JpPcEa3Tt8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916827;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=5tPFpv83aasjbra0bIYccUAWciIMVTilOFZNb1J6lnw=;
	b=v3CJgAo4HNIKK6olz6US63agrGW8iFyxO+J0QJsAJZ2Ddl5Bn+ddY0HHKoUXUNvt0aU7
	 vdSExyK9q9K1zoGmVmE/ldtggjTQHuhXu97CtSHsuUfUR7tVG8DBegld6ueuQ0lW3FRqp
	 ThWCG8i9bvYn4xK8q93QqHmcReqa8U4EjQ/bflzuPE6lnCc4s2F9KGTBPFGGEzGWRWjM6
	 5ExbQo4Xti627AtHCbnFYRhEh7g8jWxv3YrAXLCmXOrWepySP21QQYHFutzvrxTPNfNRk
	 TGvihi88ziB/URPgaTd74uLi6NiCZ/qWoBgfp07RlhmVw6BZnxwhWjwGenjdhFk9z0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eMgkP1f2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 263F7606A31A;
	Thu, 10 Dec 2026 15:33:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=eMgkP1f2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 368B41F00A14;
	Thu, 10 Dec 2026 15:33:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796916826;
	bh=5tPFpv83aasjbra0bIYccUAWciIMVTilOFZNb1J6lnw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=eMgkP1f2Xh1asLgCT77TTER6qRPgIRj1nxj+ofIsoMOiz+MbfNuNhAc6HtRCTkyR/
	 nRXCL9JQKIbVtq1ZDeg+ILQiK7JQgcCqUFm57KBetaRVIfrTOZh/mqzrqsiTAS6Y38
	 UWs4EqU4sIQYc4lJt/Bgge3YvjhDoX7TnxdVW2bM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Iago Toral Quiroga <itoral@igalia.com>,
	=?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 014/443] drm/vc4: Hold a runtime PM reference while allocating the binner BO
Date: Thu, 10 Dec 2026 14:33:37 +0100
Message-ID: <20261210134020.218530344@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Maíra Canal <mcanal@igalia.com>

[ Upstream commit a7d7a25b566635ac1ee6af1c3ef06484cf752c3f ]

bin_bo_alloc() arms the out-of-memory interrupt once it has allocated the
binner BO, and accessing a V3D register requires the block to be powered.
vc4_submit_cl_ioctl() already holds a runtime PM reference by the time it
reaches vc4_get_bcl(), but vc4_create_bo_ioctl() reaches vc4_grab_bin_bo()
without one, so the write can land on a suspended device.

Take the reference in vc4_v3d_bin_bo_get(), which covers both callers, and
take it before bin_bo_lock so that runtime PM is never waited for with the
mutex held.

Cc: stable@vger.kernel.org
Fixes: 35c8b4b2c0fe ("drm/vc4: Allocate binner bo when starting to use the V3D")
Reviewed-by: Iago Toral Quiroga <itoral@igalia.com>
Link: https://patch.msgid.link/20261111-vc4-irq-cleanup-v2-1-aa757bb742f2@igalia.com
Signed-off-by: Maíra Canal <mcanal@igalia.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/gpu/drm/vc4/vc4_v3d.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/vc4/vc4_v3d.c b/drivers/gpu/drm/vc4/vc4_v3d.c
index 1dd41e2855d11..052389c8f895b 100644
--- a/drivers/gpu/drm/vc4/vc4_v3d.c
+++ b/drivers/gpu/drm/vc4/vc4_v3d.c
@@ -324,11 +324,15 @@ static int bin_bo_alloc(struct vc4_dev *vc4)
 
 int vc4_v3d_bin_bo_get(struct vc4_dev *vc4, bool *used)
 {
-	int ret = 0;
+	int ret;
 
 	if (WARN_ON_ONCE(vc4->is_vc5))
 		return -ENODEV;
 
+	ret = vc4_v3d_pm_get(vc4);
+	if (ret)
+		return ret;
+
 	mutex_lock(&vc4->bin_bo_lock);
 
 	if (used && *used)
@@ -344,6 +348,7 @@ int vc4_v3d_bin_bo_get(struct vc4_dev *vc4, bool *used)
 
 complete:
 	mutex_unlock(&vc4->bin_bo_lock);
+	vc4_v3d_pm_put(vc4);
 
 	return ret;
 }
-- 
2.53.0



