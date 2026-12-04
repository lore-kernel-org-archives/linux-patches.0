Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383569;
	b=L1hup4rO+FFAvlPoS0pjDAQLBabxSbkPr+9B9WucB2rmffuDIpJ0z+c6nYfMaTj6accH
	 f1eTTrM41qsdTRMRJd6YUDja4atOXISGiwCE64y+0DK2HjzHfuz6ZvG+D9oEZFygEe2Rk
	 aA4/55kZQVCxLsNKVAIYA7pjWoOGWBNwqwujXLEv1U94zXLh4SPo1I5piIvnc7lBaS3tW
	 1J6xzdD/vj7PocUoNdvv+uAK0tIuo8CFXA6coT9STLa/ZmseC7IoUJs6Qe6ynAhK3lggT
	 +YFnktig2lXjpy5628yYY8bLtW+PjXeVMzuve761MQGjLJTcprlYHLfPoqaWcTxJrSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383569;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ix1VzR6T1gqJmJkbGRUpmXSNmAlgi6wu5ocmwsOS8ws=;
	b=YU7wAyyEuY0C0AfFELn5dtR23FZOt5/ZrR8CiptPnNf6zBF5BoJnB9zR3tect0lKkqdH
	 y5tebeoIYg0RRe8np5k0yzDArohe1W90L65KmdP5qczW0AgyZ8BkXVsoDPehGthV3Dejn
	 MOeZwX9PRPdbft2NTj3RYmb7BI7g0Bzo2EJFDMT0g3ach9CTr8E3d6Kn7z2lPMCBMlhWn
	 8mTICoXuvjj+0IQT7/mb9QcjKJxcsrZN0/fS9cic7Gy9cZkE7+Us89zBLF2hn/A5+KsV+
	 jVvnDn9rXdlCL1N5yxnAvtoS6BmIOsAVTbyeJFR34hlhwfY3SOSpezRYycrtTuJ4edA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bZEduz9q;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32DBA606A32F;
	Fri,  4 Dec 2026 11:26:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=bZEduz9q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9AD6F1F000C2;
	Fri,  4 Dec 2026 11:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383569;
	bh=ix1VzR6T1gqJmJkbGRUpmXSNmAlgi6wu5ocmwsOS8ws=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=bZEduz9q9UjXgnwApE9U7D7KooWx0QBx0/OlxPILwN7vD05SI9Z7cYn/BoGXniv4N
	 8uMYFqMxTuXUbtk1Yq3qjnxu7lyyC+LRTdqQSWkFedlnvfoTaTPBfBbnXj/EKjPwjl
	 sT3XLGP+jOR24LUW3OUjJ9drdQFvAkELu6WZ23b4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Jonas Gorski <jonas.gorski@gmail.com>,
	Daniel Machon <daniel.machon@microchip.com>,
	Florian Fainelli <florian.fainelli@broadcom.com>,
	Willem de Bruijn <willemb@google.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 275/555] net: dsa: b53: fix the SRAB grant timeout check
Date: Fri,  4 Dec 2026 19:05:18 +0900
Message-ID: <20261204100619.621568418@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100603.988357525@linuxfoundation.org>
References: <20261204100603.988357525@linuxfoundation.org>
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

From: Florian Fainelli <florian.fainelli@broadcom.com>

[ Upstream commit bd7fc60896b3de8ce677142142c96277377e5167 ]

b53_srab_request_grant() polls for a grant up to 20 times, but checks for
an iteration count of five to detect a timeout. This rejects a grant
received on the sixth poll and reports success when all 20 polls finish
without a grant. The latter allows a register access to proceed without
ownership of the switch resources.

Check for exhaustion of all 20 iterations instead.

Fixes: 967dd82ffc52 ("net: dsa: b53: Add support for Broadcom RoboSwitch")
Reviewed-by: Jonas Gorski <jonas.gorski@gmail.com>
Reviewed-by: Daniel Machon <daniel.machon@microchip.com>
Signed-off-by: Florian Fainelli <florian.fainelli@broadcom.com>
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 drivers/net/dsa/b53/b53_srab.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/net/dsa/b53/b53_srab.c b/drivers/net/dsa/b53/b53_srab.c
index f3f95332ff17e..2687f08cc966c 100644
--- a/drivers/net/dsa/b53/b53_srab.c
+++ b/drivers/net/dsa/b53/b53_srab.c
@@ -105,7 +105,7 @@ static int b53_srab_request_grant(struct b53_device *dev)
 			break;
 		usleep_range(10, 100);
 	}
-	if (WARN_ON(i == 5))
+	if (WARN_ON(i == 20))
 		return -EIO;
 
 	return 0;
-- 
2.53.0



