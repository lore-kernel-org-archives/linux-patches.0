Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797442999;
	b=yXxNmbCk0KZ2ws8CU16fyVuQdk6PbmqlMEPi3aUCvQ99OAVPMQr1O2RwQyQyK/Vtw/g1
	 jN7v5I5CN3HDNGJLfELSLTtCqHV8VxDxbuiLJXptz9Y6ZkS8lefBrFQCKJeFErgbQfE+H
	 R+bjp4W7MXjVhrShKlA3iRPlKJ7AsXhcyhCYiJmRjyF8N6ZHQtyWhYRCdzJItqyqQ6w1b
	 G1ZjEi09TiR6WGLTm88fW8so2UkQqBwcWNl2onWEzwfI1fWd+AJd4C+8rIKjjnYQgtFXZ
	 n2JOrRQ4trblG+ghUH8qrsIncJ2SV0C2NCQ2fetue2dg9BhRItVmU1N50V/U6Kb+GvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797442999;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=X8ncMm/f2pdLR0gP1MT+M2tDuLzOEApkgqW2FdLrhw8=;
	b=smTaDVVURr59fJvaLM5T+ina2ACJ2xxsy6RkXEjSyZcToKbzN/dPwr98swGK0l4jfc74
	 YS5PEObOcqTflabFUqth29mLzPSJfJv0ywUfcy9pfyESwtplG6GuVqlTIRMJOmnZSPX7U
	 U687AJQmtRxiNaFSGNZ/z9unuGicwLCnxMVymuP6RTw2AaofsXMNYCns+wUlVBDYFbVlw
	 s4BNw02g/Wzh81ofJVlLpKxgUuQ7wd9AxAwhTttCNXUMI/EsQhRa7BfFKQ3d2KPZbNwwF
	 gbMglMHpaM5/0upvrvTdSG1CNus8chUw1aXJS6TB0EdzA6/LSCacfx2rdmKr0ekn2jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZqZ8P2b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DAD5606A31D;
	Wed, 16 Dec 2026 17:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=xZqZ8P2b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B12D31F00936;
	Wed, 16 Dec 2026 17:43:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797442999;
	bh=X8ncMm/f2pdLR0gP1MT+M2tDuLzOEApkgqW2FdLrhw8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=xZqZ8P2bgIAjIj4mADpbWlQuoR1F4Y3pKL6HFyuAi0Wo2dhv8es/Yk5QNQHNiXumQ
	 x06wxnGSzGWCbGQBY9erMJ5wmnQII/rRJbK6Az7tiPewzV8MJCOUhhPHdhcHFrJVF1
	 3KWbJwXA4ke4Ma1x9KHdTyVa1C+vcxS0nDxfUk+0=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Guangshuo Li <lgs201920130244@gmail.com>,
	Damien Le Moal <dlemoal@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 235/631] zonefs: check multiplication overflow in zonefs_fname_to_fno()
Date: Wed, 16 Dec 2026 15:46:51 +0100
Message-ID: <20261216145300.382599509@linuxfoundation.org>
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
index f1ebe46084570..ddde0b595c125 100644
--- a/fs/zonefs/super.c
+++ b/fs/zonefs/super.c
@@ -632,10 +632,12 @@ static long zonefs_fname_to_fno(const struct qstr *fname)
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



