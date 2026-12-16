Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441093;
	b=WjqfXV9guXXm6f5k2LCePcJH8C5wSltV/wamewzGsJjWxPatMa6uahdDT7YqLHFzT1Cr
	 BqdfRcI9buW2pFWPKeZMwRWeyYbqxAfr/tY1+GB7t/ce5GeFR0vN6h3G1M2aguRPdB2F4
	 P+z68GrLONY4GEiFCl2AoKF64GAa8NfrBWv8mbZeXU7cmN0zm0XGzcrjFvAskWQO7gV54
	 6YbfxbzIvgOQ+fDnWDgmhttlMOidRv8zyVs+c6AkVzNG8Q111LbFq0spniiVzRdjJO93k
	 IL3nqvA5hijzIh8l8aM3gGJ1phrlyK5mqziZVHrmR9+XmppWOBFWWEk5BM6+SaclnUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441093;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+VpJ9Cit7XLBAp3/t0K7U2deR8KTYfNWW1LRS+vUGHo=;
	b=lkqvIC9p+6dmIyOOoYoXmbbjCgi1Pgv0KOnpDU63+jNrCS9ygtHvQFezgkPyog6wr6ct
	 7r0ls2ZemavkdhENvmFghIXWfuuKvLTKSwtsfy3dbD2VkVY0nJ3LLIm13VMZqyRp+P+PR
	 eeKSXLl/RAMTBzhEVAB3Qcwfhh+eH6oOYfizvlg9ddVjsJTie2/C2ufgJu3Mai/WxWeFN
	 TbR0TcHqM9w0Wci9viKiKZTqeIggOWy0o7QZ/DHohdJQxjWkOI7wtUxDljS0WrwcsObDl
	 qbni3wtFEcWhWoXWKfKKtLbWpKkXkkme+r+KeZgi4bqyzrdTumToASHFGA7SNYyd8QQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q1mYOm7G;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AA92606A31D;
	Wed, 16 Dec 2026 17:11:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=q1mYOm7G
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7EBBA1F00936;
	Wed, 16 Dec 2026 17:11:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797441093;
	bh=+VpJ9Cit7XLBAp3/t0K7U2deR8KTYfNWW1LRS+vUGHo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=q1mYOm7GWqFtQ5OiaDLi39/761bFEncJ2TxjpPbrvTRBemVBjinkpr6qhUWfOlMFz
	 98Ie9MI1gczCNMAQn9x2zKiC2ahqnppmYek/i+mzPChcYrmgJA3v0hd7k0a96/1+/q
	 5LyIjd4JpsvcdlKSr8bjhaSpnxw5ZClixLT0/3EY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 300/747] zonefs: check multiplication overflow in zonefs_fname_to_fno()
Date: Wed, 16 Dec 2026 15:46:10 +0100
Message-ID: <20261216145314.031052251@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145305.510565757@linuxfoundation.org>
References: <20261216145305.510565757@linuxfoundation.org>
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

6.12-stable review patch.  If anyone has any objections, please let me know.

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
index 72408d8f9345c..0246c679d80a0 100644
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



