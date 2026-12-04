Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388401;
	b=UsoaO0jBeu30hs6D/UBgfy/89FdPjOPg7H1c7UboZyh1myy7iKjMDYQ6DmZZrz2YJVL6
	 kVyCoulIa9ML3qV4KCoRwgHKK5R2yUlrtmcx1YYvXVvypbI62AK1E+FctauRdsT255AbR
	 O8AP3OKMO7clskB9OzT9cNzaM0CSTSkrXvAeN9a2v1qh5Xkx6txQIOqJIFNTFIAag0UFJ
	 ttDHgxslaZQYiKZkZW29aajsjj7uKLEScqCcMbw23T+WnFkgF9pp/ymS3oEk//rZx82XQ
	 IS6PEWO3WkZXj7cDwtEo+vWo0QDYGl/co6u+c20SJStiwzQxCDa240PASKhHZyMnklQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388401;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=bkLmR7KAF3eJtAawVpTNo7SdoN5VCdxpLSE4Nvc27Ng=;
	b=HRocRiocEv4nsxz3AJaYSoizybopt/DNflD4gB3tTJ55KpTX6ZI591ymp/uUbJZuKbN8
	 6FNcjcUFRqnKD4awpW0Ym5q8REKS5/ha5WrxHfKj6Vaji5rRLbCh8ug/RWNBXb3yp6y3t
	 BONZ0sfHMXYwUCcTdDRgU6qNRVZjeW4sHNHG/ua34C3dVQdpv7M2XDXCrgqxvEIKq9ysK
	 e+8SrWxGCVtcQeWP0Ts0l85yyoz7qixBxjvcFzIWHcZDyh0XwzDbX1fXLvfyaanJxNoOC
	 U8ce7fVlh210GuMaSTtk+mvKM8YTv+ES5K5q8kg8nWCESP3ptXrUs3wRAElZvxKCY2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1uw538nz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9097606A322;
	Fri,  4 Dec 2026 12:46:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=1uw538nz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42E801F000C2;
	Fri,  4 Dec 2026 12:46:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388401;
	bh=bkLmR7KAF3eJtAawVpTNo7SdoN5VCdxpLSE4Nvc27Ng=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=1uw538nzOfd5UufkWJYcHseA4YzJBesDNElD7BLDdWmzq6dqSYxUkR55DBofoiGQ6
	 sCpd3KjvvXpgV2SeQTaytOlPKMK87AhfRxwfwbHLKlrH+oN5uQ15KBT2nZsmbS76VP
	 ExlqkMDH7HxvYZuhT5qD0v3OEigIuhPMeAFgtpsU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Josef Bacik <josef@toxicpanda.com>
Subject: [PATCH 6.1 0581/1059] comedi: ni_660x: dont poll without a DMA channel
Date: Fri,  4 Dec 2026 19:01:52 +0900
Message-ID: <20261204100659.208287132@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

From: Josef Bacik <josef@toxicpanda.com>

commit 5a0c88567a5ebbe24ecb7828e200f63ed972718f upstream.

A counter command owns a MITE DMA channel from ni_660x_cmd() to
ni_660x_cancel(). A command does not only end by COMEDI_CANCEL: when the
reader is too slow mite_sync_input_dma() sets COMEDI_CB_OVERFLOW, and
counter errors set COMEDI_CB_ERROR, and comedi_handle_events() then calls
->cancel() from the interrupt handler. That releases the channel and
clears counter->mite_chan, but s->busy stays set until the owner has read
the rest of the data and seen the end of the acquisition.

do_poll_ioctl() only looks at s->busy, so a COMEDI_POLL in that state
ends in mite_sync_dma(NULL, s), which dereferences the channel.

Test the channel like ni_pcidio_poll() and ni_sync_ai_dma() do. The
pointer only changes under dev->mutex, which the ioctl holds, or in the
interrupt handler under interrupt_lock, which is taken here.

Fixes: 894db1197347 ("Staging: Comedi: ni_600x: Added support for comedi_poll.")
Cc: stable <stable@kernel.org>
Signed-off-by: Josef Bacik <josef@toxicpanda.com>
Link: https://patch.msgid.link/20261027-llm-char-misc-comedi-v1-3-1899771ee15b@linuxfoundation.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/comedi/drivers/ni_660x.c |    3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

--- a/drivers/comedi/drivers/ni_660x.c
+++ b/drivers/comedi/drivers/ni_660x.c
@@ -459,7 +459,8 @@ static int ni_660x_input_poll(struct com
 
 	/* lock to avoid race with comedi_poll */
 	spin_lock_irqsave(&devpriv->interrupt_lock, flags);
-	mite_sync_dma(counter->mite_chan, s);
+	if (counter->mite_chan)
+		mite_sync_dma(counter->mite_chan, s);
 	spin_unlock_irqrestore(&devpriv->interrupt_lock, flags);
 	return comedi_buf_read_n_available(s);
 }


