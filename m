Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911627;
	b=OsOoVhMj5fyAoR4fSGGfr4Y48+DXuUtQsGLtsZucLnryw+1uCxK8GEmho9Al0a6VvSM5
	 tBw99+QiQkUHDTDH54MOT1egjZFxz4TGBWEWxebHbXn3ZrFZ61Hw6uofM4aFTV7i3chB/
	 DrrEfX6p6klUPMw+I/SJr9FnFyCmLtqb0RYDletrmDGiUuYD4bn82mdhj7mAfNKTr8nv6
	 N5rEjN7jZttPt9UdL057oVcCYLjwzdTCn7T4TMRr4+4IXCybA/OrMe6CqxOQzFG9gjUQC
	 1INDKGewQZTxu8y48wdguU9jECYnWnr05WjcESwjtLzHbODCPX8ExOuxmqYX3SoMXWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911627;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=IddvSXpbTJB5peWa4sN9L8SwjfpZbmqyJoUskJt7m1g=;
	b=W3+koQgXaK+SZG7oTPhs9ZzQ6TVFtXDtpddKmEPVSfPp20IBv6fDSc2yOCuByeAiiGaR
	 EaFKwBpFRg+tUQhcizx4O5Cfb5Wh3t+ccxYBliYyulgL9RvPAerbPaDdJm0UEWbR1AKcp
	 g+NY10M/QKKjMlAvl2+d4EBIr/vtSrP9JYN9+O8yHDN9F/kC09e0jxng2fDTXOEv4IdhG
	 /xZ/U7Hwo85aqIBBSiLEp3+HpkAVuIf1WmOJQMdfeXT7FdrG6gCIcGCeinRFXB6BXqvb2
	 sQeETMCOZhTWHXPxaCE4jdJz9OCm4GDICmEqcCWsg2eqCeHRDaUkejvKvt2CUYe80og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JU43UA8l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47869606A31D;
	Thu, 10 Dec 2026 14:07:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=JU43UA8l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99DCE1F0092B;
	Thu, 10 Dec 2026 14:07:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796911627;
	bh=IddvSXpbTJB5peWa4sN9L8SwjfpZbmqyJoUskJt7m1g=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=JU43UA8lAYLhhhajLiJ4/Ht27P6jIB/QuA84+dR1D3ITxi50dMvzSOpHH1U8iu3Ij
	 bLFDn3FhADeF7b3jlGbyHUG+3dF7Y3tTXPoonYww0yGQXk1hhMIp8jsK9OVlv2s4G/
	 T1kn1nXlzUg6Fpg0SFmjjw1MadC9woWkrI6m8aT8=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Bernard Pidoux <bernard.f6bvp@gmail.com>,
	Tanuj Sharma <ertanuj96@gmail.com>,
	Sasha Levin <sashal@kernel.org>,
	"Claude Opus 4.6" <noreply@anthropic.com>
Subject: [PATCH 6.18 027/588] net: rose: fix OOB read in CCITT facility parsing
Date: Thu, 10 Dec 2026 14:31:39 +0100
Message-ID: <20261210134032.703711358@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Tanuj Sharma <ertanuj96@gmail.com>

In rose_parse_ccitt(), the 0xC0 (variable-length) case validates that
len >= 2 and that the length field l is in range [10, 20], but does not
check that the remaining buffer can actually hold l + 2 bytes before
performing memcpy operations at offsets p+7 and p+12.

With a short facilities field (e.g. 2 bytes) and l=10, the memcpy calls
read up to 15 bytes past the buffer into adjacent heap memory. The
overread itself does not reach userspace: rose_parse_facilities()
catches the overshoot with WARN_ON(len >= facilities_len) and returns 0,
so the facilities struct (a local variable) is dropped before
getsockname()/getpeername() can see it. However, any ROSE neighbour can
trigger the WARN remotely (over the air or via AXUDP) with a crafted
CALL REQUEST, which causes a reboot on systems with panic_on_warn set.

Add the same bounds check that rose_parse_national() already uses for
its own 0xC0 case: if (len < 2 + l) return -1.

Found by manual code inspection during a security audit of bounds
checking patterns in facility parsing. Confirmed with a userspace ASan
reproduction of the same code path.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reviewed-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
Signed-off-by: Tanuj Sharma <ertanuj96@gmail.com>

Co-Authored-By: Claude Opus 4.6 <noreply@anthropic.com>
Signed-off-by: Bernard Pidoux <bernard.f6bvp@gmail.com>
(cherry picked from commit 781bf5939b1a3203916f43e8240af20f0fd56c15)
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/rose/rose_subr.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/net/rose/rose_subr.c b/net/rose/rose_subr.c
index 3f5effe7977f0..cd9201eeaee0e 100644
--- a/net/rose/rose_subr.c
+++ b/net/rose/rose_subr.c
@@ -369,6 +369,8 @@ static int rose_parse_ccitt(unsigned char *p, struct rose_facilities_struct *fac
 			/* Prevent overflows*/
 			if (l < 10 || l > 20)
 				return -1;
+			if (len < 2 + l)
+				return -1;
 
 			if (*p == FAC_CCITT_DEST_NSAP) {
 				memcpy(&facilities->source_addr, p + 7, ROSE_ADDR_LEN);
-- 
2.53.0



