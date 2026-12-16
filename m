Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442105;
	b=q1QMfehCZcX5JCHD7Xm8MPSpEL8RTmHWWbrcf3HN2olFXHOO0pmqsDAQ3ReduzdWgUVw
	 LZt3E8wEoc1XerkyGm2F4Az/Cp71qyXq3wmGykySXog/DIKtspZUksGjAibz/yz4N23Iy
	 oGxtd+6BvZcvo91VyvswaJmueS3zeCE+CSK4+8e09qUE45mH4WSZvHnz/bM5/R/So9+pf
	 N/WYq/2vZwJ+X1Hc12jBDaiS3Tw/qv8fs3shuBIdD+5ZobrUoXLlT/R+GzyhtRCO9n0Fy
	 aaGHCq7jAUwzvqSbDFrAb0vI2uV6CUnKU5qvnOkym26alFheZa+uD3e/ZVqrBmn0Qdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442105;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=XRsYByHiGL0PONVrSzc51qqTjWukETSnkxNRCcbZPdc=;
	b=y8PCcU89IbieSlrbTi0CtCr+C9KfSuDpNxZGzSR+0bMC+CPn3PQBxUNk+ljq5IPi0HWt
	 j4q2rHqRZHWGx2DJ+SCJZ9WLjvRyI10dre8jVNyYvjFWzmsIm0DyVNQ1Gqx0tGMoMpUm4
	 D24+wmZwdGL/8W3vwDkFjv6XDJQ54qEOjpFxOuScn7XE9+M9PZGqOe4u5DPkULp8+iIxz
	 YBPEY0uiQ6tzX2haa+eySUSelungkBafQNVjH6MgT/fXXfSrbcKgqwpHtIZrrqNd85TrA
	 6IfHV5qhQ/svT5gS0xHzYLXZ2Sxxis8X5wIlALuvvRAZ4h6ZD90436x9HYJ0n/BuZjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mzpda6s0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3561B606A31D;
	Wed, 16 Dec 2026 17:28:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mzpda6s0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8B5A21F00936;
	Wed, 16 Dec 2026 17:28:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442105;
	bh=XRsYByHiGL0PONVrSzc51qqTjWukETSnkxNRCcbZPdc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mzpda6s0ep5EUzc8kmYa5OeAapaJl9cmKCDtcT4WnHFoxqexZI0RPb3B2ng7OELrx
	 l6EHzncD0ew2X3+FJrqUxETR63dYcGeK1jBmdoKtg0fC+aVDxq0miQ8iEv5t2VCsvJ
	 VKKPdW1HXWCOfXSquLJGaQUwP9Uu11TlhDbG1y4A=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Ulf Hansson <ulfh@kernel.org>
Subject: [PATCH 6.12 661/747] memstick: rtsx_usb_ms: disable poll_card work on removal
Date: Wed, 16 Dec 2026 15:52:11 +0100
Message-ID: <20261216145323.245504871@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Myeonghun Pak <mhun512@gmail.com>

commit b3aebfc62ab0efef6c57034ab635dec8b7b30663 upstream.

rtsx_usb_ms_drv_remove() sets host->eject and cancels poll_card, but a
concurrent rtsx_usb_ms_set_param() that already read eject as false
can queue the work after the cancel. Its callers, memstick_check() and
ms_block error recovery, are stopped only by the later
memstick_remove_host(). The delayed work can therefore run after
memstick_free_host() frees the host.

Use disable_delayed_work_sync() to drain the work and reject later
queueing. Probe initializes fresh work on rebind.

Found by a static analysis tool under development.

Fixes: 4676741a3464 ("memstick: rtsx_usb_ms: Fix slab-use-after-free in rtsx_usb_ms_drv_remove")
Cc: stable@vger.kernel.org # v6.10+
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Signed-off-by: Ulf Hansson <ulfh@kernel.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/memstick/host/rtsx_usb_ms.c |    2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

--- a/drivers/memstick/host/rtsx_usb_ms.c
+++ b/drivers/memstick/host/rtsx_usb_ms.c
@@ -817,7 +817,7 @@ static void rtsx_usb_ms_drv_remove(struc
 	host->eject = true;
 	msh->removing = true;
 	flush_work(&host->handle_req);
-	cancel_delayed_work_sync(&host->poll_card);
+	disable_delayed_work_sync(&host->poll_card);
 
 	/* Balance possible unbalanced usage count
 	 * e.g. unconditional module removal


