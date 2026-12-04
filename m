Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796381773;
	b=YpmOzWTD6Oj5n+C5Ge9OUKPgw2dNqSt08uGHYumCjE9+HYXYvhZKKTT3LBbJz+lMCN+a
	 CpsIa5WdgqFhOU5oedJfVpC86t7GFt8oWnwFLaGIoQY225Uu08ZoM8/hdJl+MVnMVwvVr
	 SGp3zY20ZJunMcPVlXLG4iulddHfSBn48WzHYp0L/wLo+y+boT0ugcPM+nVFcXaCoAbtu
	 ERh6DmhohbrJtI7l5j0fXUq43uTNupebyl9ADC2BqquGA+YdemUG7KWFKvww1iGS9FpRX
	 hNbQbopLx0YzUJUK3Go/XcV+4+kZdOz5aEVZb4KtmCst8Em2tAGvzYMrBwCsLed7gYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796381773;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=EFOTSEUaBbfpNur9aOyIXs6QPE/fvSVNdBf49ju1NDM=;
	b=ufh+E9fAZQabyw+thWvCJjslgIUYP32G1NwKBnJwHikDaCzJ7ncpvH4k4sSjWcoZvQT8
	 xT3PGmrHICgBsdMhiRln0Bsb60kYjOQOZ+6vRZ8wEpYkGzqY3u/AaxGBRotWN5HjtuMT2
	 AP7ySE95RbAnbyEXx0qmbNe4AuWWeX1mvMrAdGt6AI/Zm+z6jcpyuok5freielIXO2OAb
	 5ImQ8IIsgzLtFgmFsrneTiBrf0hRlGd+2okG6abUc3chVJxY/xZFsPat3frhG3v8bPZw6
	 XdzJC1Ge/inWA5ehTvqOs/eyQLNE0ocByfoSKtG2ZEJCqh79m62Mz+MJ/023AwoCKBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mnOuFHXa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 965E4606A336;
	Fri,  4 Dec 2026 10:56:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mnOuFHXa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 153781F000CE;
	Fri,  4 Dec 2026 10:56:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796381773;
	bh=EFOTSEUaBbfpNur9aOyIXs6QPE/fvSVNdBf49ju1NDM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mnOuFHXa/VVonAIsTHm6JYBosqxHWqGtAvj4pTDEevF1xXVv2RaNgR8umHxtfC6tk
	 ioULdCf2AnUnR0Muh86CeKCYCDBzqm9iUp2LqqDLtkPLrqinG1ThllTkdHEM3VVZ+O
	 OUvEqdPp03Nx9sBZ+kXhN7yiSI8A58TKYyGhz+CM=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 167/703] Bluetooth: mgmt: Reject zero multi advertising rotation duration
Date: Fri,  4 Dec 2026 19:01:06 +0900
Message-ID: <20261204100632.326266192@linuxfoundation.org>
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

From: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>

[ Upstream commit 4e0dc0523bd98adbd45ce1c66dd1a96d4f6a3ec9 ]

A zero def_multi_adv_rotation_duration makes
hci_schedule_adv_instance_sync() requeue itself with no delay, spinning
the request workqueue. Reject it in Set Default System Configuration.

Reported-by: Sashiko <sashiko-bot@kernel.org>
Link: https://sashiko.dev/#/bug/linux-24ecb695-0c5c-408a-a016-a980c3115e95
Fixes: 17896406ff35 ("Bluetooth: implement read/set default system parameters mgmt")
Assisted-by: OpenCode:claude-fable-5.2
Signed-off-by: Luiz Augusto von Dentz <luiz.von.dentz@intel.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bluetooth/mgmt_config.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/net/bluetooth/mgmt_config.c b/net/bluetooth/mgmt_config.c
index c4063d200c0a6..3eb7b76e94faa 100644
--- a/net/bluetooth/mgmt_config.c
+++ b/net/bluetooth/mgmt_config.c
@@ -206,6 +206,14 @@ int set_def_system_config(struct sock *sk, struct hci_dev *hdev, void *data,
 				MGMT_STATUS_INVALID_PARAMS);
 		}
 
+		/* A zero rotation duration would make the advertising instance
+		 * scheduler requeue itself with no delay.
+		 */
+		if (type == 0x000c && !TLV_GET_LE16(buffer))
+			return mgmt_cmd_status(sk, hdev->id,
+				MGMT_OP_SET_DEF_SYSTEM_CONFIG,
+				MGMT_STATUS_INVALID_PARAMS);
+
 		buffer_left -= exp_len;
 		buffer += exp_len;
 	}
-- 
2.53.0



