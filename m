Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797869375;
	b=pZVPE3Mmlf3DQmROKe+LUWnEP3G9c+7S5W0Z2gHZXrygcK0D+sTRySBGOccWfcHSlwnX
	 iXGBQKMEgpfx9obw4ICiCw2LdhQ6UgbB/7f5cBNfyX52tHRpJtZEDuvQIMao3m44GBcSZ
	 HzOICGw3KHeeZXCc+88IjwxiL3vqKrajeAzqLt7Y5hEXJGjiti286uBMMWFvF1Mg08eaJ
	 sR5SmcwxiBqCf3IRsbX/n7VUBMch/T6r7GHBFc0eksCjfepX6Nr/J85r35UYb6w2yMdC7
	 x6vDM2Yg1M9WJCrFp75UTCfRXjIDcuxIuaCcS5xWOCbAN0f5baaX7DfBWLc7XJynTEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797869375;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=eqnaY3Q4xPAjc5apSmbeIVpTQ9YZKwjrXWrNC3dtAUU=;
	b=Y75u9VKOneMOSmVM6BrAxH2DOAHEHXId6hS9KkEzd9My9FREyCVjS5iq/pgoGDS0EPsF
	 Q4Y/ZFRgiK/zXutXCH8jAJIJ3zb58PNjv+GSF9694TjGYmBFnoKrTCY49bC2o47PNJotF
	 wWzrjvUS11sDF+OFmvtRdoQKaxP14wZZhuHm/xK2LIB2cwqc110CJfVyS95Uk1QNNQTZh
	 osA5BBh346ukmMVgaHW1+07rYruzqjD1zX87TewPKfzP8M2HR/Yb2ndo1yXtU4ocRrYyZ
	 JNUoT2oCVighEMd46hnKKUztFe33oMR2uvzh8uav72Klv1NfgDd8j/zP12p/hrfnmnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uporjTYQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F6A2606A336;
	Mon, 21 Dec 2026 16:09:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uporjTYQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A16861F000D9;
	Mon, 21 Dec 2026 16:09:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797869375;
	bh=eqnaY3Q4xPAjc5apSmbeIVpTQ9YZKwjrXWrNC3dtAUU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uporjTYQ1rBk1CqkxMaDWdAQNAHeDH+WRKdGPnmnOXuT3ui9j8BPzIL2nXMqmkhmg
	 2o96zjzQvP/JJbAlnrE0khwohvhLXxrOaS80Lv0H2vdw1u9tYrXKXuUkYISXStQ5ML
	 yAxfglzUjCqyoPhwNwQGfg7KOsmje3Kq9/3aRzIQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Hungyu Lin <dennylin0707@gmail.com>,
	Oliver Hartkopp <socketcan@hartkopp.net>,
	Marc Kleine-Budde <mkl@pengutronix.de>
Subject: [PATCH 6.18 012/336] can: gw: reject frame format changes in UID updates
Date: Mon, 21 Dec 2026 16:49:13 +0100
Message-ID: <20261221155103.604476094@linuxfoundation.org>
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

From: Hungyu Lin <dennylin0707@gmail.com>

commit 0fba90969c68e1831ca8e3502a4a00a80033dd42 upstream.

UID updates replace only the modification rules of an existing gateway
job. The job keeps its original flags and hop limit, while cgw_parse_attr()
selects modification functions using the flags supplied with the update.
A request that changes CGW_FLAGS_CAN_FD can therefore install CAN FD data
operations on a Classical CAN job.

As in cgw_remove_job(), require both the flags and the hop limit to match
when updating a job by UID. Changes to either setting are ineffective
because the job keeps its original settings.

Fixes: 456a8a646b25 ("can: gw: add support for CAN FD frames")
Cc: stable@vger.kernel.org
Signed-off-by: Hungyu Lin <dennylin0707@gmail.com>
Acked-by: Oliver Hartkopp <socketcan@hartkopp.net>
Link: https://patch.msgid.link/20261205094741.38176-1-dennylin0707@gmail.com
Signed-off-by: Marc Kleine-Budde <mkl@pengutronix.de>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/can/gw.c |    4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

--- a/net/can/gw.c
+++ b/net/can/gw.c
@@ -1114,7 +1114,9 @@ static int cgw_create_job(struct sk_buff
 				continue;
 
 			/* interfaces & filters must be identical */
-			if (memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
+			if (gwj->flags != r->flags ||
+			    gwj->limit_hops != limhops ||
+			    memcmp(&gwj->ccgw, &ccgw, sizeof(ccgw))) {
 				err = -EINVAL;
 				goto out_free_cf;
 			}


