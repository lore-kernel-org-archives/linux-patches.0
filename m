Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386634;
	b=4klBL7dTWaKmpirvWU8/XASCFt8DDfPiagXKUuSja6BKq7XFQyMA+MWDDKZGiPvrWk1Z
	 fbuSzHBfKsGOPkMGEptFoJ6oLLTLYNjY0rs58xsFIRbe8QDSf0yvkKPKbKjI4Z/eahP2m
	 n9eqF3LdehAbsmQb+T4tlwPVeLLJzuh81u+aQF06Lp2yR7zRvjz99N6jvWYa9Ss41bK/W
	 XvbgSdPe9V+FeWDUUErEMAqBWCkdnxEAYKk1WSJpXFFV358Segya8qGvH2iuly6/Jl6sm
	 RqzdnD0rA2msgh/TOrPh910y44HgD7JPhf+Ku+FKzFNMQQXuzdAnsthOWmwYnmncLFg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386634;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=whZonDkpzQPuCNYQAPrmMRpaK6z50e8wr5u+trlkd5o=;
	b=TYr8Tliaad/IG5UX2dLqePkI5WVLnpMmqPD/1UC5rIGroNm4aJzNFbe66OQ2LQdk2jvr
	 FUrA5AO5/17z/aqB4Cdk7vig/5c+Gvg/GFfFQr/0ljKXEG4RsztsszOFEBhAC1lHJhCTk
	 tMakiylpqxHZY+4hrpAot9jKu+e2o4XZ06LwbwxEP9rl6+JU1PIbto7EghwYlBvX4k4xk
	 Dn8FJl0nLz6fuBUmKdsXzHfC8ZuK0yeFojK1rf1EEm7NSjomefOVUSikQUrlPVpTP7VZx
	 l0qy/O0I0shBWfgMCRVLr9BCy3qXbQGAC/ZDf39LVA0Itejiktlmi3YcpXiPRVZ8WqA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c6Ywa2IL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFE14606A334;
	Fri,  4 Dec 2026 12:17:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=c6Ywa2IL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A4291F00897;
	Fri,  4 Dec 2026 12:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386633;
	bh=whZonDkpzQPuCNYQAPrmMRpaK6z50e8wr5u+trlkd5o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=c6Ywa2ILQco3Hn9ifvR3I/rYt3OdJdZh3Ql0PKun2NZ4If4bLNF0yoLe9HXDDsm1l
	 0067X7n8hHBdt6oWlHTFCPfYYZPv6dAtRaO+J9SngPbdnEC3lPbwzDTztTpOUsxNMX
	 Z7ZpoyozlwP/VBC3QKPu7x35IWchLGR6SdeZVXuA=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sashiko <sashiko-bot@kernel.org>,
	Wayne Ho <wayneho219@gmail.com>,
	Guenter Roeck <linux@roeck-us.net>
Subject: [PATCH 6.6 1047/1167] hwmon: (sht3x) Fix overflow when writing alert limits
Date: Fri,  4 Dec 2026 19:07:54 +0900
Message-ID: <20261204100729.471583797@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100702.047403948@linuxfoundation.org>
References: <20261204100702.047403948@linuxfoundation.org>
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

From: Wayne Ho <wayneho219@gmail.com>

commit e6872defbb2eb1dc61b3ea168ca13e1362efbd86 upstream.

limit_write() encodes the limits with 32-bit arithmetic, which overflows
for the largest accepted values:

  (130000 + 45000) * 24543 = 4295025000 > U32_MAX
  100000 * 42950           = 4295000000 > U32_MAX

Writing 130000 to temp1_max therefore programs -45 degrees C, and
writing 100000 to humidity1_max programs 0 %RH, so a limit set to its
maximum makes the alert fire instead of never firing. Reading the
attributes back returns the cached values, so this is not visible from
sysfs.

Use 64-bit arithmetic and clamp each result to its field width. Even
with 64-bit arithmetic, 130000 encodes to 0x200, which overflows the
9-bit temperature field, and 100000 encodes to 0x10000, which is still 0
after masking.

Prepared with the help of an AI coding assistant (Claude); I reproduced
the bug and tested the fix on hardware.

Fixes: 7c84f7f80d6f ("hwmon: add support for Sensirion SHT3x sensors")
Cc: stable@vger.kernel.org
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://lore.kernel.org/linux-hwmon/20260725222229.EA69B1F000E9@smtp.kernel.org/
Signed-off-by: Wayne Ho <wayneho219@gmail.com>
Link: https://patch.msgid.link/20261113054857.97048-1-wayneho219@gmail.com
Signed-off-by: Guenter Roeck <linux@roeck-us.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/hwmon/sht3x.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/hwmon/sht3x.c
+++ b/drivers/hwmon/sht3x.c
@@ -384,8 +384,8 @@ static size_t limit_write(struct device
 	 * adapted for fixed point arithmetic and packed the same as
 	 * in limit_read()
 	 */
-	raw = ((u32)(temperature + 45000) * 24543) >> (16 + 7);
-	raw |= ((humidity * 42950) >> 16) & 0xfe00;
+	raw = min(((u64)(temperature + 45000) * 24543) >> (16 + 7), 0x1ff);
+	raw |= min(((u64)humidity * 42950) >> 16, 0xffff) & 0xfe00;
 
 	put_unaligned_be16(raw, position);
 	position += SHT3X_WORD_LEN;


