Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797436018;
	b=GKB6v+Pbz6QRDiV3cL6kafw6OmFnB/6oLXBBrjZ/z+xWRplfjDHwKOs5nSCcgnbE2YAd
	 7FabcQqUj2BiyKYICGM8E6qcr6KPlMfklBCNEv3UbDU3b1zF4Q3vyTYSDwMTtAKY59L7z
	 bogbXT4TJ8uoVa4HgKOET1b7FNhk6i65DSwhBjFvgNclC2I4BXYOhG89rhKErNr5QSuvg
	 DJRxBxZ4ODnSBKB112AwN+dag7qpMciyn8Vz7aspXY8zDvnLRnxF7rzgtRYkWGwQz9lGj
	 w7x49Hzoal0fRAp9yvyV47Qcm2pVjEn1At26hvqYAEZtArr6aHdcXVSPY3z7wuT23Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797436018;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=LPyMo3ZlbF384sVRyhKF+MJ1e/aXYQxFU/8t4cRfo+s=;
	b=44hXmgLYUFFUAFt8wkjR7m4jw4CZR4VtZlZsNWyL02WnDZHDWrfz04R7oZfaxRLboa/D
	 9kqRGv/7+AMnm23dEVk+32mlo7C2peeDPOl/2grLF3jsX9zHkO5oSgpnq9b5zosBDD1sS
	 73pYkv3H2u86yRl0OELRTuL+WpakvA/MZHV8iNdQIu+ijCSUzNTvgFpaz7HjKMHAUl7UU
	 FSgisVVmxsukKRd7Pgno75qSIS6z7Ijhu8icHmTUurz9xlZZP714zKGN8Vu1O7fDRqRtq
	 P5GrXMc1ccLL7vWOXit6b6ro0nqY+UCz28XqvK7qHItL2rCuOFs0BAH6wkKIPGcC63Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mN+oPkz+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3812606A322;
	Wed, 16 Dec 2026 15:46:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=mN+oPkz+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 746881F01572;
	Wed, 16 Dec 2026 15:46:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797436018;
	bh=LPyMo3ZlbF384sVRyhKF+MJ1e/aXYQxFU/8t4cRfo+s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mN+oPkz+sZob5QaHHXaN3zQGwkxaSUtsf6Lb+1LryooMmi4BoRKilzNA4CeFVv2KY
	 D2ntbHPfuZBYDV0DjSnyCCvffdakyh1rHhAMKfIBYl4q9MY6e07p+oULrMOx9xNA+p
	 cmh90iQ/52YnnjPfsjU5opH0rt+LgdQb0yZBAswk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Tanmay Jagdale <tanmay@marvell.com>,
	Paul Cercueil <paul.cercueil@bootlin.com>,
	Andi Shyti <andi.shyti@kernel.org>
Subject: [PATCH 7.3 0858/1124] i2c: octeon: Fix infinite loop in clock divisor calculation
Date: Wed, 16 Dec 2026 15:49:59 +0100
Message-ID: <20261216145404.336933706@linuxfoundation.org>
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

From: Tanmay Jagdale <tanmay@marvell.com>

commit 7d6a4116629018cc42ea12f337236129cce5c54d upstream.

When mdiv_min is unsigned, the signed mdiv_idx variable is cast to
unsigned as well in the inner loop condition comparison, leading to an
infinite loop.

Fixes: 114c69f4be3f ("i2c: thunderx: Clock divisor logic changes")
Cc: <stable@vger.kernel.org> # v6.10+
Signed-off-by: Tanmay Jagdale <tanmay@marvell.com>
Co-developed-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Paul Cercueil <paul.cercueil@bootlin.com>
Signed-off-by: Andi Shyti <andi.shyti@kernel.org>
Link: https://patch.msgid.link/20261113134128.58826-2-paul.cercueil@bootlin.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/i2c/busses/i2c-octeon-core.c |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/drivers/i2c/busses/i2c-octeon-core.c
+++ b/drivers/i2c/busses/i2c-octeon-core.c
@@ -823,14 +823,14 @@ out:
 /* calculate and set clock divisors */
 void octeon_i2c_set_clock(struct octeon_i2c *i2c)
 {
-	int tclk, thp_base, inc, thp_idx, mdiv_idx, ndiv_idx, foscl, diff;
+	int tclk, thp_base, inc, thp_idx, mdiv_idx, mdiv_min, ndiv_idx, foscl, diff;
 	bool is_plat_otx2;
 	/*
 	 * Find divisors to produce target frequency, start with large delta
 	 * to cover wider range of divisors, note thp = TCLK half period and
 	 * ds is OSCL output frequency divisor.
 	 */
-	unsigned int thp, mdiv_min, mdiv = 2, ndiv = 0, ds = 10;
+	unsigned int thp, mdiv = 2, ndiv = 0, ds = 10;
 	unsigned int delta_hz = INITIAL_DELTA_HZ;
 
 	is_plat_otx2 = octeon_i2c_is_otx2(to_pci_dev(i2c->dev));


