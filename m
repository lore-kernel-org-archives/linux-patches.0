Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796389614;
	b=sIHhEzg2lFii835WfeAwUskbtJejBkQdTbn70AOs/HkAHjPH6kxnApwNIxLg8/Am9qlH
	 ju2OKXX70LdQ6/N/ZmooOHJmat+KK7Hm4rnCLPsA13C1me7F7m7rnXU0wccYbpDoB9iG6
	 LiGzIhJW6db5o2tn0hGtzXOWEym6KR2NdF8oXGeBWDZzFsynCJVzckjGsDqGVqjjTDEkk
	 7oQVbPlHEddv4/mWANdpsv8egUsCEfJ9wH0LoQPlc6sarHe3CBTlAv56Khp04tniaoVfB
	 0hnD23/rCzJt2GJqMtyYkIgROmAU5lkAOPD1jIJ66N4BuQDQKYGR+Y2u7SIPZrYbT8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796389614;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=0PJuPYy7ihvrpxnu9L+Fg6ZGppdIKq9P8pgNlX4fkrs=;
	b=aks5dclLOIhWtZ0ChGWKNcncEE1CX8/s0aayyF2EczkOu8O2cS789dUjErtck7QxyPz5
	 mCtEqenTVV7cRbkHRsk0Abx/Lmnwf8ZWWl3+9EQQ/R4BIDFC00lpQt1RsAhRmYuF7E1c0
	 IqfNdgGWlns+Nmre46SEz6mO8ucezcar9+2D9ZhJkLQHkNd5wX2EaKP4vxH9qDwuWsOBZ
	 qvztt5jFvuEbIpkYI36DgZP8Oa/cTiFr1+ncv64b8bn+PqjrnsWj8jqdLX2adbdkvYEeZ
	 Az29ueGbT0teeEDnpXlmUFURFcj+w331plkQyRaycap1nDh61FEizxd0qR6/4Sllj3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zEpVZPmi;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 240AE606A32D;
	Fri,  4 Dec 2026 13:06:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=zEpVZPmi
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D40D61F000C2;
	Fri,  4 Dec 2026 13:06:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796389613;
	bh=0PJuPYy7ihvrpxnu9L+Fg6ZGppdIKq9P8pgNlX4fkrs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=zEpVZPmiTbKn5OtyAQ7ZL+SS111cNVYuwWjypTDgtk4liJaUiBXg/bjxB97s4n1FZ
	 oWlVtIFdJzeO/wcUWoXvEG2Hx0Ct0heBdcIjHWsGW2s7DyfUjPcl03zUcCjePxcHvb
	 eeYigI/M6Vc35Nfbv0mk8iwRJUd1BKWGUulM/qxQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Stephen Rothwell <sfr@canb.auug.org.au>,
	Jakub Kicinski <kuba@kernel.org>,
	Bagas Sanjaya <bagasdotme@gmail.com>,
	"David S. Miller" <davem@davemloft.net>
Subject: [PATCH 6.1 1059/1059] net: phylink: fix sphinx complaint about invalid literal
Date: Fri,  4 Dec 2026 19:09:50 +0900
Message-ID: <20261204100711.385496844@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100643.980430235@linuxfoundation.org>
References: <20261204100643.980430235@linuxfoundation.org>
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

6.1-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Jakub Kicinski <kuba@kernel.org>

commit 1a961e74d5abbea049588a3d74b759955b4ed9d5 upstream.

sphinx complains about the use of "%PHYLINK_PCS_NEG_*":

Documentation/networking/kapi:144: ./include/linux/phylink.h:601: WARNING: Inline literal start-string without end-string.
Documentation/networking/kapi:144: ./include/linux/phylink.h:633: WARNING: Inline literal start-string without end-string.

These are not valid symbols so drop the '%' prefix.

Alternatively we could use %PHYLINK_PCS_NEG_\* (escape the *)
or use normal literal ``PHYLINK_PCS_NEG_*`` but there is already
a handful of un-adorned DEFINE_* in this file.

Fixes: f99d471afa03 ("net: phylink: add PCS negotiation mode")
Reported-by: Stephen Rothwell <sfr@canb.auug.org.au>
Link: https://lore.kernel.org/all/20230626162908.2f149f98@canb.auug.org.au/
Signed-off-by: Jakub Kicinski <kuba@kernel.org>
Reviewed-by: Bagas Sanjaya <bagasdotme@gmail.com>
Signed-off-by: David S. Miller <davem@davemloft.net>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 include/linux/phylink.h |    4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

--- a/include/linux/phylink.h
+++ b/include/linux/phylink.h
@@ -610,7 +610,7 @@ void pcs_get_state(struct phylink_pcs *p
  *
  * The %neg_mode argument should be tested via the phylink_mode_*() family of
  * functions, or for PCS that set pcs->neg_mode true, should be tested
- * against the %PHYLINK_PCS_NEG_* definitions.
+ * against the PHYLINK_PCS_NEG_* definitions.
  */
 int pcs_config(struct phylink_pcs *pcs, unsigned int neg_mode,
 	       phy_interface_t interface, const unsigned long *advertising,
@@ -640,7 +640,7 @@ void pcs_an_restart(struct phylink_pcs *
  *
  * The %mode argument should be tested via the phylink_mode_*() family of
  * functions, or for PCS that set pcs->neg_mode true, should be tested
- * against the %PHYLINK_PCS_NEG_* definitions.
+ * against the PHYLINK_PCS_NEG_* definitions.
  */
 void pcs_link_up(struct phylink_pcs *pcs, unsigned int neg_mode,
 		 phy_interface_t interface, int speed, int duplex);


