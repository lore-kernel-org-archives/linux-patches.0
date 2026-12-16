Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435371;
	b=NmFbIPq49bFSi71qf4MnjPVp9XRqqzTjtBsrPEdyBuVGSJM8HXbNknZd8QbMUNYUGp8B
	 eiyD8fhd4kMG8ntav/ZOTMKwnVXRfHk/DQKC6f8QHxh5vi8/Maa1vbFu+tUOggD7sNfta
	 dDqG+IgNzKpwLqKwzJa9EJkF9G9aM4GRp3YX/XrSWbCyq2WGjGn5ZjUJo+iqjrqtAtl/C
	 otA9jvbnrukGn5tcVAvt3biGyOxV+T8kPpX+pjkf+nC1RyJJ6rwhZMqXfwXIgGa7WOFx6
	 +SdbGDaCIzsPMQaGn1IShV3PbwyJlFdW1wJ85f7OKd6GGGqw6n7zbUwPl+N6+BPjoXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435371;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=u4mnwNF0lKa7PBjm3WBD98PdzAmetERKMUkcUEzxWG0=;
	b=TA2s6TNfw7ErAHMDed76JpIfAuEdAVu0cdViT0UEDnHQbz29CmnzCG7Hqxe6P8L77Lpa
	 rHhxa3QHQ3jqddwcQ6auKf4DigWNSnUvBUQYmVyQ41o1YbffoHmqO81kwNFlh3WqhLCK8
	 ia7oWv2vU5z9udEB2V/Mm73qvmeL6thYeBRtGuUByniZ9egfndx4QnKsJffFkh6FppSDN
	 6RhySxXT8vgyoxPxKVtg3zC0YyqVP44AOrx+fYPQbc5lOWGgKvj+L9LKJoCKo2c2nreaZ
	 Tziep3G3jnOvwSuF/qV+G4D/XNPstFnsCkn/rh2KixTmshR/OR/6Xds3J9dxxfIdeyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yCRAxESt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C67A606A32E;
	Wed, 16 Dec 2026 15:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=yCRAxESt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7F1911F00936;
	Wed, 16 Dec 2026 15:36:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797435371;
	bh=u4mnwNF0lKa7PBjm3WBD98PdzAmetERKMUkcUEzxWG0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=yCRAxEStjwdDvvNwcPBMMNhASnks4E8oJ1rUjKOkrX/Zu80XxOZUb0yJ7jFhH682l
	 6xhGZNPRgmRGp0hBiZ6fumgLt4arIl7I16tG+25UdgTNAVQgwHAzcqIGPIyKeWu/xA
	 DDF1Q8FAy5ZHlsj6OM7RPsFifyKoMjM++5RcIj5M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yige Jiang <yigejiang86@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 7.3 0676/1124] drm/mediatek: Keep the mutex node reference across deferred binds
Date: Wed, 16 Dec 2026 15:46:57 +0100
Message-ID: <20261216145359.656193719@linuxfoundation.org>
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
@@ -630,7 +630,6 @@ static int mtk_drm_bind(struct device *d
 	if (!pdev) {
 		dev_err(dev, "Waiting for disp-mutex device %pOF\n",
 			private->mutex_node);
-		of_node_put(private->mutex_node);
 		return -EPROBE_DEFER;
 	}
 


