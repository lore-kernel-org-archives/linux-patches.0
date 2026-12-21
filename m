Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868973;
	b=teBSQQkUpAgUK3n812eYONFfBwA3+6r4+R2AIA3rSpF/OOOSaxgdSMRGfbH5vgRMPVpZ
	 0xlda2vakqXU54FErhnKmNfS/QijoMwbs8SiFOZMSOqkz+MXO5Op+U8e1ZZsiY28aqIJP
	 8sIAK1d8fHq7SQ1lhoezvc4dLyAV7NwUG17HXQSxK7XHUPMULN3fjKOJ1j8FFwKER2qXW
	 KBP3/ErOCv2OdLU/HAwuwfGo9UdlGbf23F0C6MUyO0jonLPYyIqd6wDew6emY/hEPkAJM
	 ysCxDJmgtuaZengQu5azlF2Z5NN47q+82MGfEl341LjxF3yoGZ7iEOkhQnQ+dMUEgNw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868973;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=F2X+NEyOCSCj08x+cfy+YVCvcuwTPZ4WTi15Wr+vuEg=;
	b=xdiYeSpsF+dv4890lQa2uzrgA3RGBNAwnswKkKrFy0hPiBX6AVkKeiTVvlC8/JJgTJhF
	 HCtn/IkPOZ16QB+F6SFUe8KaMr6njfWCg5EGY+n+KqW3jKt8YL6+xdhtmaMH5zgskQlcP
	 DVlbfC2KsKHh3ffNZZ81dvf/10HdsIJK6jNibnV/99QgpxdTHx7pAS1KcBWvmfeupSYwn
	 9cPJ8ygO6izJsIHHDNgQIn6BXPaitv5qiOZoP/NfLd9iRWvgBPEemmEAxyViW3WCqGml4
	 gCi1lkZoeQQGhbls94l4yga7k29V6e9ogYctj7YhVKE0bJS7dxpPx+M46KCQYcsU7ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=biyXBVPW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A61EE606A31A;
	Mon, 21 Dec 2026 16:02:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=biyXBVPW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 147241F000D9;
	Mon, 21 Dec 2026 16:02:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868973;
	bh=F2X+NEyOCSCj08x+cfy+YVCvcuwTPZ4WTi15Wr+vuEg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=biyXBVPWnLnMKEBGnzmwlLGoZgyiQOY6HZFgczJNdgDy6o6lmh5QilAS/oie4XZK/
	 5KxHt8R6ufpRtHRK+lalBHp+OA++sTIKsf8I3sv4e/q2ztrBOKk8e/MPkI/pnDZhnO
	 YPMArtLUQGotBbEO4Z54x5j7y0X7sTz5PwDqKQn8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Wentao Liang <vulab@iscas.ac.cn>,
	Inki Dae <inki.dae@samsung.com>
Subject: [PATCH 7.3 174/359] drm/exynos: dpi: fix panel node reference leak
Date: Mon, 21 Dec 2026 16:51:14 +0100
Message-ID: <20261221155110.112973598@linuxfoundation.org>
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

From: Wentao Liang <vulab@iscas.ac.cn>

commit 869fdc8ba846ee6fec452cc34cf104f9f7142113 upstream.

exynos_dpi_parse_dt() stores a reference to the remote panel node
obtained with of_graph_get_remote_node(). Nothing ever drops it:
exynos_dpi_probe() only needs it to look the panel up with
of_drm_find_panel(), and the two parse error paths return without
releasing it either.

Release the reference once the panel has been looked up, and on the
error paths before returning.

DeepSeek-V4.1-Flash and OpenAI Codex were used for analysis and patch
preparation.

Fixes: 86418f90a4c1 ("drm: convert drivers to use of_graph_get_remote_node")
Cc: stable@vger.kernel.org
Signed-off-by: Wentao Liang <vulab@iscas.ac.cn>
Signed-off-by: Inki Dae <inki.dae@samsung.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/exynos/exynos_drm_dpi.c |    7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/exynos/exynos_drm_dpi.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_dpi.c
@@ -174,12 +174,15 @@ static int exynos_dpi_parse_dt(struct ex
 		of_node_put(np);
 
 		vm = devm_kzalloc(dev, sizeof(*ctx->vm), GFP_KERNEL);
-		if (!vm)
+		if (!vm) {
+			of_node_put(ctx->panel_node);
 			return -ENOMEM;
+		}
 
 		ret = of_get_videomode(dn, vm, 0);
 		if (ret < 0) {
 			devm_kfree(dev, vm);
+			of_node_put(ctx->panel_node);
 			return ret;
 		}
 
@@ -242,6 +245,8 @@ struct drm_encoder *exynos_dpi_probe(str
 
 	if (ctx->panel_node) {
 		ctx->panel = of_drm_find_panel(ctx->panel_node);
+		of_node_put(ctx->panel_node);
+		ctx->panel_node = NULL;
 		if (IS_ERR(ctx->panel))
 			return ERR_CAST(ctx->panel);
 	}


