Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382026;
	b=nOWE74DX3VYAe6QqJEEeMPlrn0aPNLqY1txlgMeaGLWwjAq3iEL6daRJV+epEa+kdU2m
	 k+Bupy+ZdH5cbw6QnV1yq7zOwCvcPirNpm1C/12y6IvsRBHdU1lB8U+8QtbdUtU0d0MIB
	 kWgDUN2gUaqzlTAtzMd8JjxQCuEiH5b9ErpJ5khhWGVcOJqfrKETP1JbyQz78HPwOwNjB
	 q2GHzousNbBZuo5ipFI2Iz7kEveaPZwm8ae48nDkDunfN9VSrwHV1AKmywoTx6wbTDurW
	 tLtKiolRsTrNmwYKfOZ9u73Wtyvpw0LVZDgEgIa8gS1s1injJMMrzEirClaL1Fb3WKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382026;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0BBfdZ4JogqQmphHJEYUQoZJonxZCg8YkZz4gRu6kPY=;
	b=stUzXebv6HyI/0dlAhnwgohAr3gSjnAoQGewnmM3HCOAuX/H2u8WOqZ+/YTeEUyWWR2A
	 kvcLBxU9XzJrGMBUXtdTsHpSUU4W5ttWQKqSr6he86s09aZBvvnFgVrjoPcE/8IGXrisJ
	 JggzxS/2gy56juJtf8HgrDudAI28PvBocJjB9GlKVZK7N7FC4pVGB/ArV0tknL5cpj1j0
	 /NkLYc5oTn9a7cycr9EewxC5aUl7ijDjeNuFsJtHtCflspjwQScyuIxRcVWFIOc4nIUiE
	 /d6+B2ZrAxS/1ivOi1XJB/dpmOF8Da4Cr5uTslOJDeHTwJyZOBZrGA5JIriDXST9lhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nTPIruq7;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84EFB606A33C;
	Fri,  4 Dec 2026 11:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=nTPIruq7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 03D781F0092C;
	Fri,  4 Dec 2026 11:00:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796382026;
	bh=0BBfdZ4JogqQmphHJEYUQoZJonxZCg8YkZz4gRu6kPY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nTPIruq7Gn6KCCG6eG1uaH31FQDomvYLxLg4W7QdgnEJFBLyKYRFm1BeB7tUKpoyT
	 srd/m5jM1NEh+loL6vzAyUTm24Jjs1WU/cLMI/EDRKeur5XXuTlKbpnHhAzvi7hBfm
	 CSoMuHmg8/q2578uS7BLqnNbCCiSWaenL8CH8QXo=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Zhu Jun <zhujun2@cmss.chinamobile.com>,
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 235/703] tools: gpio-hammer: Accept the maximum number of line offsets
Date: Fri,  4 Dec 2026 19:02:14 +0900
Message-ID: <20261204100634.066469466@linuxfoundation.org>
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

From: Zhu Jun <zhujun2@cmss.chinamobile.com>

[ Upstream commit 0b3f1876d6db7fad0391ce714b315269b0dd5758 ]

The offset count is incremented for every -o option, but the final
check rejects the maximum itself and reports one extra offset. Only
reject counts above the maximum and report the actual count.

Fixes: d1ee7e1f5c91 ("tools: gpio-hammer: Avoid potential overflow in main")
Signed-off-by: Zhu Jun <zhujun2@cmss.chinamobile.com>
Link: https://patch.msgid.link/20261120061827.98066-1-zhujun2@cmss.chinamobile.com
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 tools/gpio/gpio-hammer.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/tools/gpio/gpio-hammer.c b/tools/gpio/gpio-hammer.c
index ba0866eb35814..1b33691a68a36 100644
--- a/tools/gpio/gpio-hammer.c
+++ b/tools/gpio/gpio-hammer.c
@@ -159,10 +159,10 @@ int main(int argc, char **argv)
 		}
 	}
 
-	if (i >= GPIOHANDLES_MAX) {
+	if (i > GPIOHANDLES_MAX) {
 		fprintf(stderr,
 			"Only %d occurrences of '-o' are allowed, %d were found\n",
-			GPIOHANDLES_MAX, i + 1);
+			GPIOHANDLES_MAX, i);
 		return -1;
 	}
 
-- 
2.53.0



