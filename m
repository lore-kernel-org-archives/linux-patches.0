Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389553;
	b=J8F7/XgyeOD7Zgiuy10QbJh2jC0raKf5wklBTCueznyaa2eaVeZrazm8V6pjL/eSREkW
	 DO4N5418umf7FQcU4uPsXwK4IFSjQdg8fe55RxDLXA/svtKD8uwrlKT9jK2iDOGoTJqRT
	 WPX5aCuPuIKz5dwS25yHNDrw+Tib7W1W7tHTELeySH0o8X10ShSnO5JTEZIspjJwaCCdT
	 FFFWT7RHXwqyzqFl9DuUV/T2FF+Gi0A9qJIPMlmrYgaV/V7T95uRdn95xV/A07w6YYFtF
	 oPsiIGyGIGzAWqUL0wGCM5Jk9A8qnfnEgB8YchvP4Accs/nipZviu1NoEeSZ4dAw6nA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389553;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IMzgrHmduc2eYC9AgMJbRYiRaUhEcg/seXv3Xi1xlv8=;
	b=wPUM41FMOcafV32xiMy7eLDL6KAqmHpUobZO5W+LDBZTytFia9mZdzWPebJgEoylOvh0
	 X5EsaZF9GdoFVli2bJWf5DotxvPtksSV/0Fn2dXB1Up6RiJc0KfeA3EcNpcdDYk88ZQ7O
	 LYpX4MDeMzKJpz0zy46xfdx4nzexx+7HwtN5++5V7UB4+kQU2yT9D2/gVpwSmO+7kTzD/
	 5m6/TytIq7FAn1r1hWQjaFXB/YUy2uOrlzXBCysYqhvJXqUX5DdI8Fd07Rm6sTEflG8VD
	 AimTlboZggOgARjiB2KnUBI25hf4bjtX5LJMFDJkVqCz0tiAIb2C5TBTH/eXJT/CjFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I2Uc7Dgb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BCF0606A322;
	Fri,  4 Dec 2026 13:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=I2Uc7Dgb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 864C31F000CE;
	Fri,  4 Dec 2026 13:05:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389553;
	bh=IMzgrHmduc2eYC9AgMJbRYiRaUhEcg/seXv3Xi1xlv8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I2Uc7DgbuFoD9u0X4EeUhTDPMDBWXA3NbordjrWSDUsH2nUHc+6SCv3NUNsMNZzQE
	 1s0LgMmunKwIiNI5j8IKwOBz6uk2aEz80SpswX6MdvpOirVrt75XZ1Mh5H+DTifmF3
	 Fuc7bHl6z7vOkfUuKk/9viiSLF4UDBowghJm4WMM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Takashi Sakamoto <o-takashi@sakamocchi.jp>,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Takashi Iwai <tiwai@suse.de>
Subject: [PATCH 6.1 1037/1059] ALSA: fireworks: Abort the transaction on a bus reset
Date: Fri,  4 Dec 2026 19:09:28 +0900
Message-ID: <20261204100710.824559074@linuxfoundation.org>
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


