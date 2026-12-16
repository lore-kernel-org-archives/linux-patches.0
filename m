Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797445242;
	b=UNAmE8MaI+uMKXkYOdj8/Vm5CCHpBqwNAtW1jJ+1GK387jwyaKWRZRyUt47RssdP1g7L
	 rB+GIqtXNoqkArdIWZ7ZnVSFdCvqFxvn/HzrzumoxE1FSN0Kh5mBEQhSJ85/K8pPQTDlf
	 gLBSiUJHB3REiOxtxJK2lNu++ktpUVS+EesVRunoCSEZS96J+Bfl5+SxXjBOhLKdBev/U
	 zum+7EEaOqe4dTWCBW34NLl5VZYDqjtW1U9cQhqgqg4omWfn29mwK01rBxWGfouc1hQnN
	 ykw12nSvsXRxyfHaZvnhQYawdzvvUiB2VTBamUUQU+LcBLl2sSc5TzTzwX4aTjgSt8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797445242;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=lFvLhCze/0XsQODOoPAsitg8adxQ8ByjAN9C5yNUQVw=;
	b=mH6qXBWkxD1fNdMZ5tiOLrum+NA2jkv0QF4xIO4Zovoy+whAwRkonllwxrviErtT5k7d
	 E4iHZrfyyLp9ijWyt9O0hy0QPuTKD/hDbZHPvp3U1a06DdRkzDxQ1UhrMn4dDt7a3unoT
	 /ffHpxwe2PWDkbkH/7tgrLqXm5/DDUz2VK5ByQ5pV9VI54w0D2/OG1FBZFJLwspg2D0Tx
	 xCGRAR53b0DRS7s6w2AWUxXDzzMTGD8VoQwPbItu9s6ZPEQ+xjKO4VZAhsh6gI9IuMEY5
	 4fh/IRSRcGF9Ab4iaL8ABlw22kaKmJmsbEIAY65IM8yJqVMi7LFNt4IftUzRVYaFWJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ggMJDHhC;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC70B606A31D;
	Wed, 16 Dec 2026 18:20:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=ggMJDHhC
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 445BD1F00936;
	Wed, 16 Dec 2026 18:20:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797445241;
	bh=lFvLhCze/0XsQODOoPAsitg8adxQ8ByjAN9C5yNUQVw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ggMJDHhCO44H+hOksnEIzgZsBe86ox3lkuDC0oJwxb5oII/uoUZ5AC9mQCaoljrFa
	 4zuEPKL0yWTcpn2ST65djwFy+WYmtKt4RWbSNI1twXcoPoEPbAJA/epimHepycD5yZ
	 IEfR6c11ffDZ54Pn/BRVNJjpFQidbkudHpX2lDfo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yige Jiang <yigejiang86@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 6.1 390/540] drm/mediatek: Keep the mutex node reference across deferred binds
Date: Wed, 16 Dec 2026 15:50:47 +0100
Message-ID: <20261216145257.074482333@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145245.998752809@linuxfoundation.org>
References: <20261216145245.998752809@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Yige Jiang <yigejiang86@gmail.com>

commit 1b1dbdb20548d5f100b00ac14eed793196a9d2ff upstream.

mtk_drm_probe() acquires private->mutex_node and releases that reference
on probe failure or in mtk_drm_remove(). The component bind callback does
not acquire another reference, so it must not put the node when the mutex
platform device is not available.

If this bind failure propagates through component_master_add_with_match(),
the probe error path puts the same reference again. A bind attempted after
probe has returned can also leave the stored node without its reference
for a later bind or remove.

Remove the bind-time put and leave the node reference with its probe/remove
owner.

Fixes: 119f5173628a ("drm/mediatek: Add DRM Driver for Mediatek SoC MT8173.")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
Reviewed-by: CK Hu <ck.hu@mediatek.com>
Link: https://patchwork.kernel.org/project/linux-mediatek/patch/confirmed-20261105-38-2e09963f1b23@gmail.com/
Signed-off-by: Chun-Kuang Hu <chunkuang.hu@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/mediatek/mtk_drm_drv.c |    1 -
 1 file changed, 1 deletion(-)

--- a/drivers/gpu/drm/mediatek/mtk_drm_drv.c
+++ b/drivers/gpu/drm/mediatek/mtk_drm_drv.c
@@ -360,7 +360,6 @@ static int mtk_drm_kms_init(struct drm_d
 	if (!pdev) {
 		dev_err(drm->dev, "Waiting for disp-mutex device %pOF\n",
 			private->mutex_node);
-		of_node_put(private->mutex_node);
 		return -EPROBE_DEFER;
 	}
 	private->mutex_dev = &pdev->dev;


