Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869880;
	b=Ek2EMyJHrXgL7nHJasltP1RWiLAQriIZExa5zHAXEoKPJYqrBSLVS5ZpCCFR7QqzZ41p
	 y/7g2BdC6un/p5tl49UYYHOk3NMNH2UKVVy5m/Wy7FP/s6pIQT1CsOcNeUdBdzpf9bxjT
	 sxpf3oe8WtpMfH1fP73IenXxyuTJyAYCWhVtj3u33domR2KTwSXctjj7ACle+tCW/1LQm
	 LHIFYEQVG2MkTj44AWMBBJzxhgYk0tLXhKE+GqTDWH9hKi0MiUx8OUlLRSj3djx6N/ROB
	 DRImsjsSRgRapH2zpNmOZBT7wJLYwznmgrNJ1wQCKdoOYVzXqZVtypRnlG2XDEAmR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869880;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R7tFqzODkeGzaITg31CJ1sRcfhNwbp/Nq6q3Go0NBRM=;
	b=4bBcrgTUuXOGNC2yd8Xn9yvLb0IM/+UQN1zvsEygGiJ67pwO9kPJ0K0Fajbr1EUoxfLB
	 VEEx7xEhEgse/8VkyAtBWZ/4yN2RctcoxrbYiNcXqCqse5RqTg8sjcejHxgB+itGTc1P3
	 dx0jqmoPWNyDyMDQw7qTkgWuj8nzrqSvd2znOf8PHA9lTeFSmH2yr9QSPIfAOtxazq7sb
	 0CK2qKUp7NnS10QhVBwcudpeH2qOfkgYnNfwINcc8XglDrG/9u5GvNLZDrcekhdEWBQR4
	 BUcMFe4Dcz0Uy4luied5fAh0o6obIrNbvMnSxKa8Q6S9NFW/tdQXLtOvUVApUSVFCSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HfrIOfQe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06349606A337;
	Mon, 21 Dec 2026 16:18:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=HfrIOfQe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 66AB61F000DA;
	Mon, 21 Dec 2026 16:17:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869879;
	bh=R7tFqzODkeGzaITg31CJ1sRcfhNwbp/Nq6q3Go0NBRM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HfrIOfQeswi/tKb93bJLUcUyw4aEPp4+9Kplh2ltyPehZ7XFlUYymJZrVkvbAB0sC
	 IuXxQgLzEFFc+0YCfFE4/I/99ae+IRJ10E91sIObv5VdusI0wguRkJOCYTNsZ2a8Nk
	 w7rvUzQSQfjZGYKfhPqkQulkKZEfrlK7+dKSVIa8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Javier Martinez Canillas <javierm@redhat.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>
Subject: [PATCH 6.18 176/336] drm/bridge: ite-it66121: fix silent probe regression due to reset timing
Date: Mon, 21 Dec 2026 16:51:57 +0100
Message-ID: <20261221155107.426180514@linuxfoundation.org>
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

From: Luca Ceresoli <luca.ceresoli@bootlin.com>

commit 91c6675cf1b62b61fcdf3f9c245857e1dbb7a135 upstream.

Commit e02b5262fd28 ("drm/bridge: it66121: acquire reset GPIO in probe")
rightfully added code to make the reset pin really work instead of being a
no-op, but that change introduced a regression making probe fail most of
the times, at least on some hardware.

On a BeagleBone Black rev.D the IT66122 silently fails probing >90% of the
times. This is because:

 1. the regmap_read() calls just after it66121_hw_reset() to read the ID
    registers fail
 2. there is no error checking for these regmap_read(), execution
    continues silently
 3. this results in not matching any of the IDs from it66xx_chip_info
 4. and this results in silently returning -ENODEV

Empirical tests showed a small delay after de-asserting reset fixes
probing. Likely the device needs some ramp-up time after reset. No such
requirement is mentioned in the docs I could find, so the amount of delay
was chosen by testing: 10 ms worked in 100% of 25 test runs, so setting a
20 ms delay should provide a safe margin.

Fixes: e02b5262fd28 ("drm/bridge: it66121: acquire reset GPIO in probe")
Cc: stable@vger.kernel.org
Reviewed-by: Javier Martinez Canillas <javierm@redhat.com>
Link: https://patch.msgid.link/20261105-drm-ite-it66121-fix-reset-v2-1-02039d66af29@bootlin.com
Signed-off-by: Luca Ceresoli <luca.ceresoli@bootlin.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/bridge/ite-it66121.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/bridge/ite-it66121.c
+++ b/drivers/gpu/drm/bridge/ite-it66121.c
@@ -341,6 +341,8 @@ static void it66121_hw_reset(struct it66
 	gpiod_set_value(ctx->gpio_reset, 1);
 	msleep(20);
 	gpiod_set_value(ctx->gpio_reset, 0);
+	/* Post-reset delay not specified, value found by testing */
+	msleep(20);
 }
 
 static inline int it66121_preamble_ddc(struct it66121_ctx *ctx)


