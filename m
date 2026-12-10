Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911568;
	b=q6yEZA/DCLpaDKYRcVoMpR8Akz/OFmVwYaHAOin1ulrp8M0UQ+Ueue7mHUdBpzrOACVU
	 ImlzgCzDp6/3z9TfkwGh+sxnH6r10LlJ1iYkBxrvo/XHqKb/whzhotmVMp9f71ZFO32gA
	 R+R0J1saoof/um1H4nAA+p3Lo120FsJZbj2s/syiL9fpIaACQQrtlX0OqP26tQBDPnqOt
	 IMh5edjvCYM8NsEsh9RmoozRS+FYwQVtEsMtPllwyxjDLPQYJrvE7c4HfFUQ/sOcvsK1x
	 dhAIa0/J2JMdGRRPzvvwtD3S2GsEzgvTen6/Y5CHrrj/9KxWsvDgyNjl28dFnNi61Cg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911568;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9TOVVUjxjpjE4GiBDiA7Ps6vIkMMKC8/CphfhhW8cZU=;
	b=2kQt1bTbW6zSH3ZY6fpa20jAh6LfSifPCG6ws20Fvaa2qT69YuDaw4MRQcSrCuEPfIYE
	 wY5shjti8hYhdTgWr+NNyf1drWB7Ug5VK8I+Qz63+efpwWW2DUY9k5E/DGW7UffwPSmle
	 9Kl2IeOcJWThLNdNJjdw7rjRyMsqr+8mfQ2EsY82QCyN1iRqNioiiF+DiMpwrdBEVyIKy
	 jzJsA6X5/tUDW9g4kZfMTwFmVzDY0igptQdrFQSvInuZqUtn71LK27aENr/B6/GzMfDX5
	 Sn1RmYXWD2jtiT3Z8dobNuxUlZp13Mm5lYIgbxhtQogxr2N/FYNcsjYOz1TzDOGfoYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGn7+jDt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0CA6606C28B;
	Thu, 10 Dec 2026 14:06:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=NGn7+jDt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E5DDD1F0092B;
	Thu, 10 Dec 2026 14:06:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911568;
	bh=9TOVVUjxjpjE4GiBDiA7Ps6vIkMMKC8/CphfhhW8cZU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NGn7+jDtyr/6OKkFKpg4mPc+uAS5A4vIOBrCsls+ylbu26PY00EQRCBPZuUmEGfyo
	 SE8iwrdKCVzOolPtJ82qqRykIeiUR+DzHw6S8YPGtxHQA6hfRt9U/Rnoft3cWgyz41
	 gJ8lC8pCu404p++gETpBoLtHm7PxZPjoChzJG5tU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable@kernel.org,
	Ijae Kim <ae878000@gmail.com>,
	Myeonghun Pak <mhun512@gmail.com>,
	Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Subject: [PATCH 7.3 494/509] usb: dwc3-am62: shut down refclk on remove
Date: Thu, 10 Dec 2026 14:40:41 +0100
Message-ID: <20261210134036.456868984@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.226654407@linuxfoundation.org>
References: <20261210134023.226654407@linuxfoundation.org>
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

From: Myeonghun Pak <mhun512@gmail.com>

commit 9fb790aeb56b91c7c8a62dcc4bb64497b52f164c upstream.

dwc3_ti_remove() relies on pm_runtime_put_sync() to invoke the
runtime-suspend callback and disable the USB2 reference clock.  The
callback is not guaranteed to run: autosuspend may defer it, and a
reference held by pm_runtime_forbid() keeps the usage count above zero.
The following pm_runtime_disable() then cancels pending work while the
clock remains enabled.

Balance only the reference acquired by remove without requesting a suspend,
then disable runtime PM to drain any operation in progress.  Disable the
clock explicitly when the stable runtime status shows that the device was
not already suspended.  This also handles CONFIG_PM=n, where the runtime-PM
calls are stubs, without double-disabling the clock after a failed resume.

This issue was identified during our ongoing static-analysis research while
reviewing kernel code.

Fixes: 6661befe4100 ("usb: dwc3-am62: fix module unload/reload behavior")
Cc: stable@kernel.org
Assisted-by: OpenAI:GPT-5.6
Co-developed-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Ijae Kim <ae878000@gmail.com>
Signed-off-by: Myeonghun Pak <mhun512@gmail.com>
Acked-by: Thinh Nguyen <Thinh.Nguyen@synopsys.com>
Link: https://patch.msgid.link/CAGEsz8EXYLRxnOFOD=FxKn6QFFFTGhqDpsvs3q_dZw5dna8fTg@mail.gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/dwc3/dwc3-am62.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/drivers/usb/dwc3/dwc3-am62.c
+++ b/drivers/usb/dwc3/dwc3-am62.c
@@ -320,9 +320,11 @@ static void dwc3_ti_remove(struct platfo
 	reg &= ~USBSS_MODE_VALID;
 	dwc3_ti_writel(am62, USBSS_MODE_CONTROL, reg);
 
-	pm_runtime_put_sync(dev);
+	pm_runtime_put_noidle(dev);
 	pm_runtime_disable(dev);
 	pm_runtime_dont_use_autosuspend(dev);
+	if (!pm_runtime_status_suspended(dev))
+		clk_disable_unprepare(am62->usb2_refclk);
 	pm_runtime_set_suspended(dev);
 }
 


