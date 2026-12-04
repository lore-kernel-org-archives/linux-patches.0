Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382857;
	b=gXPWQMVSc1YWwvysp1eOp07GM3DLlPcC5Zfbk5jQcwHVJknM2o7IJ89jS9TWCgDDmDw3
	 sdkpPxZMU89LoW0llnSxE/1ccuRq2LdT01D9/DJLoXLFKqkfWlNMHV7GuXek+keajfN1T
	 1GNhhXIMlvxWeoA+jpNkUlkML+x3YYnacxD21gIboBi5dk2rpDHkBenbCODnwkLmG2Ln6
	 pyeK1TSnXpGz6kEOGnBNLfoAPJ8jo6hxKiDzmEvqmrYTpIA2yflG6z23qTv7siJvLcR12
	 tmazL7qHhiPx951tPFtQHFRQCi6D2Pb6mVkhj97uhGGWpA7zUOLwLTJqPGAetOsLtoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZxJROT0xlsfc0Y6GuY2EE0JmQXvjJhR/tV7GNEqCiUs=;
	b=yNofQFN+f7J+zn4xubN9I2FMwut+Vr0Vfky85CStLs87g+Crl+TDGlj5O5ltKz4b8UGZ
	 tYOaswMekezdWqsImr4FSywghZDu/4RlN+TXcABIK+nA8abf1V7Bj/fGSgMjFRzUaVIA1
	 nsoBtNV1PjvJ2r8lwlQjmoMyudiRznJuUSMFgb0EEW+UGaVECy6FqgE9GONKERTXw3K+j
	 heyg0zdmvbAQjNL9+PwF2SYqWTcKwJYG8KblkSjVvdyIYFrntm18QsDT/VrWuUIijYJQE
	 +p0wHNUcZ0o/YNp4NJxmxLNU03Pfr7dB7VLm3Y7obLcf3nnk7VY+sqq1/qAqqVDmKjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VKoj7K7M;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB3E606A330;
	Fri,  4 Dec 2026 11:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=VKoj7K7M
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB82C1F000CE;
	Fri,  4 Dec 2026 11:14:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382857;
	bh=ZxJROT0xlsfc0Y6GuY2EE0JmQXvjJhR/tV7GNEqCiUs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VKoj7K7M/fW4uqScomj/wwy+sQAtuod9tILH7xbr7J2FLBQSFVO4g1zPcCxwz2A0q
	 VA4h+Mvmf4bgfIuL1hp6KyBpBHCY9EcSbF8Hhwrg08meb5XDPGAWZulFJiJjxL4Yb2
	 JaX3DskSssFxQmzZjh8q0R+9KAFH6mGwtCNfK6q4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.18 623/703] ALSA: fireworks: Abort the transaction on a bus reset
Date: Fri,  4 Dec 2026 19:08:42 +0900
Message-ID: <20261204100644.362177802@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100627.522266145@linuxfoundation.org>
References: <20261204100627.522266145@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 890eff85e8a01012e1d3b6c54cba787416331381 upstream.

When snd_efw_transaction_bus_reset() marks a transaction as
STATE_BUS_RESET, snd_efw_transaction_run() sleeps and resends the
command, but leaves the state as it is. The response to the resent
command is then ignored, and the next wait returns at once, so the loop
keeps resending the command without a retry limit until sending fails.

Fireworks devices also accept AV/C commands, and the AV/C general
specification says that a bus reset discards any transaction in
progress. Do the same as for FCP: end the transaction on a bus reset and
return -EAGAIN. ERROR_DELAY_MS has no users left, so drop it.

Found with a static analysis tool and checked by hand.

Suggested-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Fixes: bde8a8f23bbe ("ALSA: fireworks: Add transaction and some commands")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Signed-off-by: Takashi Iwai <tiwai@suse.de>
Link: https://patch.msgid.link/20261122-firewire-busreset-v2-2-e104d785c8a1@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 sound/firewire/fireworks/fireworks_transaction.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/sound/firewire/fireworks/fireworks_transaction.c
+++ b/sound/firewire/fireworks/fireworks_transaction.c
@@ -34,7 +34,6 @@
 #define MEMORY_SPACE_EFW_RESPONSE	0xecc080000000ULL
 
 #define ERROR_RETRIES 3
-#define ERROR_DELAY_MS 5
 #define EFC_TIMEOUT_MS 125
 
 static DEFINE_SPINLOCK(instances_lock);
@@ -99,7 +98,8 @@ int snd_efw_transaction_run(struct fw_un
 			ret = t.size;
 			break;
 		} else if (t.state == STATE_BUS_RESET) {
-			msleep(ERROR_DELAY_MS);
+			ret = -EAGAIN;
+			break;
 		} else if (++tries >= ERROR_RETRIES) {
 			dev_err(&t.unit->device, "EFW transaction timed out\n");
 			ret = -EIO;


