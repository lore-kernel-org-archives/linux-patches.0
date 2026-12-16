Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797433836;
	b=S8PgfRh8VyxqKz9bTmxdXfUoLQm+88prPHMqOLp/5V0IuCkmH9WaEH87OAuOQ9bLEKdN
	 jA4X1YuCChKtXOE09uj3MdF1faF+DhBRILS+QkXFxEPLsnEBAU3ty9CQVEz3QKqSUK83+
	 SBCVJozYhstsjcGonHeI9V6ecGgnGIRIxrAHm9D2t2YtITM2FcdRnFzDPccjf0Hv44LaU
	 q23CiCT4tw4zqxARYtYwNxbuhcgtZnasA+dFM/Tuogo9F5uKHR20YuGD0CEfLUNxzbr2m
	 zXyC2f+MP8vC29b0xlOtqAkX+mOCbD7/1mqtTT1wqMzAK/mJ7JogoJa06HVVwe6nssQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797433836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=46YIv/Ek3Pzu10SKLG/H9uieLqCpUZoU2wQByCNodeI=;
	b=WebfWLycAMd9XLrjQ1IbddETPw+41ns10Zv8Y7NfodreIaQb+wBXO/a/rNm1Wt3j1WLR
	 xkRomder5YgYm+39A6cedufHLxWNQwKvbQGjP6uUDjzQr5iCQkYyhocY7fNt/E02W8bfU
	 lXiCxXfjL68vSL8+q6IFwu3UcClQTN6B6J6i+/hmDGqWlcq5czFcucglEq3NEGCfXZdMs
	 QFYTsBOUb5WDSrqshT+aPybxbxp4KmYkPU+eQw47cKES3+ISDJQ8to+ynCSz6cO/OX6AS
	 ZBKclDoHWN3FeMS77q55O3AaBLmg6CjPKNMYWLQCxcWBah/2Ulf+YflrRQA9hCdCPIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wl23a+19;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73420606A31D;
	Wed, 16 Dec 2026 15:10:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=wl23a+19
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BC5981F00936;
	Wed, 16 Dec 2026 15:10:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797433836;
	bh=46YIv/Ek3Pzu10SKLG/H9uieLqCpUZoU2wQByCNodeI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=wl23a+19cissLIO1S6lJ8Y98BYMCjlzi5hzF3uxfxgxBrO9f8NQD/3vmgsoEdEOGr
	 /MiaSZqIz8OXGumOiwRnMcF7HvZhimixTYcQnZm2BPSigYosXX9Qqf5ZLGSsTVEUgJ
	 MvlyKNKz8LPuQDjGPPtrg148cJkgsTnVmV71l81s=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 7.3 0338/1124] zonefs: check multiplication overflow in zonefs_fname_to_fno()
Date: Wed, 16 Dec 2026 15:41:19 +0100
Message-ID: <20261216145350.906520519@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145342.712504757@linuxfoundation.org>
References: <20261216145342.712504757@linuxfoundation.org>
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
index ff43d6d1ea30a..106cf304348bc 100644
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



