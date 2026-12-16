Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442557;
	b=voJ5M2hGPSQUZ7u28cu+0Kabim2w040EyH4icfq6AJSN9/5x1pjAetemOw4Jw33sVT9R
	 sdB/hixnZgTE2dCcNzduBbtza3fvFTiLRM0dA2FIMFCUvHmMRQuQZrOI9ULHhT9coETJb
	 5u8kW/TDM+iUWjukE0NMLlRkv5HvHB3aylOx6FwaReqbP+bGadRvrx63by0PiMOFYkRgu
	 per8lsKScQEwo0NXygQw3/64aqg+awdSD1RYFowaJIeBXtjABEImsHYVdXHDY1UAhaC2S
	 g5GzEmc2Yi61Gbnugy+0aRU6EvaG7qvCgcA0WWgDMYugL7w7dviD9NulUUfngtJizVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442557;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=PFU728bOmvwW08LwjMjWtUUwc/ejhrc1/Y6f9WKpCAY=;
	b=L9trKxXE/DSaDc3W6mS58fwQzUlBCDBBgPO5S+3HX7L8G00nWeYalUUmCbRfZg/Xdu//
	 NQuVDcOiX3M05OSyVyVNTXZQxbL8Ge4Ay0tk+B9O4kRXhvwTO0LsI4HPPlbYbChW8mVby
	 w8JqTp4bVRV0nN5jEGPU5JBdN3xCAQb7JNzCLuUZY0VITAPnnS3gjWC6O5ph4SBB1mViD
	 QRsH3U3GOjxLjjebWfKCFskLmu1D6nx56tz+yiirqD0UJs27r568AbGZpME2iE3jTzUD/
	 0XN44NRMRMsus3yqxzMRFClAiw5oEMtsFZH5HAodevZk/+JEfiOJif286Da0C+zyAfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qgEhnoPh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506D8606A320;
	Wed, 16 Dec 2026 17:35:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=qgEhnoPh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A40B01F00936;
	Wed, 16 Dec 2026 17:35:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442557;
	bh=PFU728bOmvwW08LwjMjWtUUwc/ejhrc1/Y6f9WKpCAY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=qgEhnoPhS6bmXMe3iPi11SKjM94ib7ptxLTR0e8LEX0TVnv9vYeede5EjvX3FrN2N
	 ft6tURPfZyLP0T9Xls9ucPWEarSMqQaMBrbbz9V/HaKqttQdFYvCWRcNm8lMm+y3MY
	 l2K8vVGc5evD+H3yiplEtyvmYhZShwVxQnoMRMto=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Fahad Alharbi <fahad@codepure.com>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Jakub Kicinski <kuba@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 040/631] af_unix: Return immediately when manage_oob() returns NULL for 0-length buffer.
Date: Wed, 16 Dec 2026 15:43:36 +0100
Message-ID: <20261216145255.013121292@linuxfoundation.org>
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

From: Kuniyuki Iwashima <kuniyu@google.com>

commit 6e5ee08eb5858d175da6768d75d163817b6a9d4a upstream.

Fahad Alharbi reported that recv(0, MSG_PEEK) triggers busy-wait
in unix_stream_read_generic() if recv() is blocking and the last
skb in the queue is MSG_OOB skb.

In such a situation, TCP returns 0 immediately regardless of
blocking or non-blocking.

Let's follow the behaviour.

Fixes: 314001f0bf92 ("af_unix: Add OOB support")
Reported-by: Fahad Alharbi <fahad@codepure.com>
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20260902202202.892676-3-kuniyu@google.com
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Signed-off-by: Dickson Wu <dickson.wu@certik.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/unix/af_unix.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/net/unix/af_unix.c b/net/unix/af_unix.c
index 8aa73ccdf67ae..dad46d994bcf0 100644
--- a/net/unix/af_unix.c
+++ b/net/unix/af_unix.c
@@ -2795,7 +2795,7 @@ static int unix_stream_read_generic(struct unix_stream_read_state *state,
 #if IS_ENABLED(CONFIG_AF_UNIX_OOB)
 		if (skb) {
 			skb = manage_oob(skb, &last, sk, flags, copied);
-			if (!skb && copied) {
+			if (!skb && (copied || !state->size)) {
 				unix_state_unlock(sk);
 				break;
 			}
-- 
2.53.0



