Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438470;
	b=C1YUHiMMCzJMdfaELX/VZivI2gveyGQTq4EwmJJYtSWVMwLRJBZL3VPUMsSvPAYCDdBb
	 sexkjbUryWwQYkD9CWQEgztvlU7lfUHTfOtGneCAR5SDlBxrL+6/4ldLoTcQZzmuKH5WO
	 0NLabL3Qhodsjdyh6LDAH8kKJZszLCpI1pF3ZXhA7e0y4LIA092Fy8biFvqCBsqGqmfVX
	 1sbbTbDMuzo/bRt2S5QEPxjcapHvSmt22xMmffxPPIM0GO3Suc1kkxa0WcynxHZk6b932
	 aoVO0fdkvjdAof/id54PJe/DTg9zfVOgqNBdyecE8HGhQVXn2OCztcK1tpFObjS0yVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438470;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iLH+Hfb/5P29mOHAnyQu45Gl473ZYOcqY9OAcgK9j6o=;
	b=pA0MF5YsRz9xMA4GooUS8qVXdaUPEEPnwRHecaugW2+V4X1XOa2ODR7IaiiMjYFZ8hch
	 cfP7xD96lWcPo0A+PboHKpQ6HD15ADhvmigMbroojsvc9KhMuQcbuUS96IY4Lq0X++HsP
	 RgaLHoUAl5FERNGmIm5hPnBTiNA5TLVqdHbj45XP0tl8op1DbWxAYqh+76c8A1P+SHgfW
	 /t7DZXQbs2aoRdaamn5lL2nZA8ahFSxkbVDj4AYKsWeaNXyUD9KwptQXSvjUa54ND05b6
	 f5c4S5R1Abg5SUQRcBYBqaNk0xRCTNpWKQNwnvhRDPbUgZkWqQ79ydVuD5tAwwELRmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W7baT+Tm;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4BEB606A321;
	Wed, 16 Dec 2026 16:27:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=W7baT+Tm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EB1881F00936;
	Wed, 16 Dec 2026 16:27:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438469;
	bh=iLH+Hfb/5P29mOHAnyQu45Gl473ZYOcqY9OAcgK9j6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W7baT+TmaAwNIrjzDNQ4XBL8rJ5kOR61k+5Mw85yluuzTJ2omzDOo12kFVYEqVSuO
	 6D2afrNNckgWcaJUMrYzRPqpLQnYqvwCCLTcCfFZMewTE+BKMewVzaHYSUTQlP2BSp
	 zF4tiw1o8ejTEtJeoh1k/pfUg3c4bymIgjxZxLxQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 315/986] zonefs: check multiplication overflow in zonefs_fname_to_fno()
Date: Wed, 16 Dec 2026 15:42:54 +0100
Message-ID: <20261216145336.890995152@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

From: Guangshuo Li <lgs201920130244@gmail.com>

[ Upstream commit fe779a359d40ece9060932467b5dbe464d43f00e ]

The change referenced by the Fixes tag added overflow checking for the
addition used while converting a zone file name to a zone number.

However, the digit value and decimal shift are still computed with
unchecked signed long multiplications. For sufficiently long numeric
names, shift or digit can overflow before check_add_overflow() sees the
value, leaving the parser with an already corrupted intermediate result.

Check the digit and shift multiplications as well. Only advance the shift
when another digit remains, so valid boundary values are not rejected due
to an unused final shift update.

Fixes: 3a8389d42bdf ("zonefs: handle integer overflow in zonefs_fname_to_fno")
Signed-off-by: Guangshuo Li <lgs201920130244@gmail.com>
Signed-off-by: Damien Le Moal <dlemoal@kernel.org>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 fs/zonefs/super.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/fs/zonefs/super.c b/fs/zonefs/super.c
index 7e345a6aa5510..ad3eb47162be0 100644
--- a/fs/zonefs/super.c
+++ b/fs/zonefs/super.c
@@ -615,10 +615,12 @@ static long zonefs_fname_to_fno(const struct qstr *fname)
 		c = *rname;
 		if (!isdigit(c))
 			return -ENOENT;
-		digit = (c - '0') * shift;
+		if (check_mul_overflow((long)(c - '0'), shift, &digit))
+			return -ENOENT;
 		if (check_add_overflow(fno, digit, &fno))
 			return -ENOENT;
-		shift *= 10;
+		if (i + 1 < len && check_mul_overflow(shift, 10L, &shift))
+			return -ENOENT;
 	}
 
 	return fno;
-- 
2.53.0



