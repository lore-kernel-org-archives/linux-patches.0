Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443596;
	b=TnIvsUKBsShfKRTTmC6kAeMqzE3TFYjMl7e+fhQxWb7z2EVWfUix89JjYnLCQrsdah1s
	 L7rRK24ZkNRZF97DO2ikauVLMol/oq2TGFHk+fHiensbpnGkmKwZduGKHIbsmLTQ/wNOU
	 zUGclwG7dx+3YAD/0379pGOK9kTninv10TFNq7zsUFk/OWtklBFE944PLxgBzUmmkxSrf
	 EFWsSjSg1qtI3UBUl8BGaAuc1G5ojFqnUP75fArj5bgQq7f3zBkWFyfM/e6mxR80CDEOA
	 Z7YxWuCxQTgDI6qrKbyTcEa3d7S1G/bdK1qPAiTugLl3UPPAijNOC2U6ZIoZgBgGUlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443596;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=B+q3RKlskhu8A0iV9OrtfG102XopqURMpc3NUQ5Uj98=;
	b=HVlzxI4SWbwYEVmekOBF71jtIICdVhItDmcLKMk2TIF9nFMBhvTFwxGrR6+zXkNI/MqM
	 lVeoxyImTEBT5SPKF/2fYt6qumr6FowO4NRNkUFJDnc9hIoffYOOHDWh/h8YqNU8aBTD4
	 V1P4yNySfHZCX0TLMyeKQtP3n+YciizPs1yQZzcNckyeTkqLxi9cgxxUCE9eZ3Wis3I5e
	 RZS3AOIToaaogfG53DgA8euBxAsfzCIors58O6idCBd921wzSQ/+/+IwmtLWAw3vYEEhO
	 sqlhcNL0eJyJa7tgpzg7fOKjjgTzBMIMxma2C7W3cUJ1x9BnJ2tZQxmxO9EpDxuP0qQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2rHWS7Un;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CD83606A321;
	Wed, 16 Dec 2026 17:53:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2rHWS7Un
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C17D71F00936;
	Wed, 16 Dec 2026 17:53:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443596;
	bh=B+q3RKlskhu8A0iV9OrtfG102XopqURMpc3NUQ5Uj98=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2rHWS7UnyhKqiramV1b7eS0HDGHI1mKQNqK/7vykXbVZzEugspYGzB+q0DMuw6gnS
	 1L5Oa2Lpj/7XUHeg+iDhVQAznoq9NMM0VG0HRdEqfBbafHYeuhnz+vmX2vhhaaN2eH
	 0c7ksyMcKIWPZWdXpt2Qvp5F5p65bUwmx/T66VIo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Yige Jiang <yigejiang86@gmail.com>,
	CK Hu <ck.hu@mediatek.com>,
	Chun-Kuang Hu <chunkuang.hu@kernel.org>
Subject: [PATCH 6.6 441/631] drm/mediatek: Keep the mutex node reference across deferred binds
Date: Wed, 16 Dec 2026 15:50:17 +0100
Message-ID: <20261216145305.718769847@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145253.832805489@linuxfoundation.org>
References: <20261216145253.832805489@linuxfoundation.org>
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
@@ -613,7 +613,6 @@ static int mtk_drm_bind(struct device *d
 	if (!pdev) {
 		dev_err(dev, "Waiting for disp-mutex device %pOF\n",
 			private->mutex_node);
-		of_node_put(private->mutex_node);
 		return -EPROBE_DEFER;
 	}
 


