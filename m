Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383836;
	b=w4G2qeYLiEI+7XP41/IZIxypqg8GCk+Qbckb5g7lZV/ledT+F57ACOMSthA4s4+aXo/Q
	 cmT91qul5SmX/s6VgibpZudoJKCUmbazWGnuGTxkcWNHjuFV2zLKn8jEk3aV0Jua4SCAD
	 uqIDp1F6GyTvFdxxT+1cB1I1BmJSRhGyCBVDv9xuWBawjuN81ZDdSorVSurLg1DotaK9T
	 NCnK4hrZqwV7CEDRExGeT7Vxf3Jwrwn7tR4NXSsjBikArsyQUO3sT8SgbXFjZ9xXQpC9g
	 vywEOM/mRb6tIsKJqjWy95C01RThGBDGy+R5OpQvT5HzC5nsa4cz7dyTYaOjinj5sAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383836;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=NtVh+YrI0KpiKqMk/5n2QxFB19O0DLmYyObe1h2Jl18=;
	b=0ndKejsT0Y2psNjgpTy8jfgLrUPx2Jnv2ovUK/iVuMlAkGLVcD1x+wMyaxXizRUBolbD
	 NhcsgFWwCUWgZFBRyLAOJra5C97XJ6W+VQMaGnLniWLvZt7T51KREK6xBEbyztQAKdFQe
	 JmXhyvZedJ90EkwkZ7Ej0F6JE+NZOa0O4YcezvXEKu+1FSDJcBTc870plofwQJGD4CneE
	 WoS+sLiPA6uOaFSYrmoJfxI/R45WL49bNKIIKkOrLtJaK4bXjHjU6FMnr5drty8ExSXza
	 76+8B3eyrspvPlwxxcry6nOqJSIxwr2oG2wlMb2jcz13x2M3SMTmreHbUQC8CprCj/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jjkJjKCn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3770C606A32C;
	Fri,  4 Dec 2026 11:30:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=jjkJjKCn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AA0001F000C2;
	Fri,  4 Dec 2026 11:30:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796383836;
	bh=NtVh+YrI0KpiKqMk/5n2QxFB19O0DLmYyObe1h2Jl18=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=jjkJjKCnIBXLtoIxgyuhM62MgVTQ1nTO3v4ELp9bhKblMwhYg/pLKO/xbF99lHFns
	 IglUlM8xIIU7Zz3DwjOpQpumGRCBDWHHOcLS0GGFWMVHakmv9upmb+ZyaYnooWWr74
	 ahA3uTiqG7jl+blqrJejxO1UhYydxoRg7Vw6nc9Q=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aristeu Rozanski <aris@redhat.com>,
	Andrew Luebke <andrew.luebke@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>
Subject: [PATCH 6.12 371/555] EDAC/i5000: Fix slot number passed to determine_mtr()
Date: Fri,  4 Dec 2026 19:06:54 +0900
Message-ID: <20261204100624.061030997@linuxfoundation.org>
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

From: Aristeu Rozanski <aris@redhat.com>

commit a088b092a8962db62327690ae2d0d68827e81229 upstream.

When the logic mapping branch/slot/channel was reworked back in

  64e1fdaf55d6 ("i5000_edac: Fix the logic that retrieves memory information")

i5000_init_csrows() was not updated and kept passing twice the number
of slots to determine_mtr(), which leads to accessing past the end of
i5000_pvt.b1_mtr[]. This was found by KASAN.

Fixes: 64e1fdaf55d6 ("i5000_edac: Fix the logic that retrieves memory information")
Signed-off-by: Aristeu Rozanski <aris@redhat.com>
Signed-off-by: Andrew Luebke <andrew.luebke@gmail.com>
Signed-off-by: Borislav Petkov (AMD) <bp@alien8.de>
Tested-by: Andrew Luebke <andrew.luebke@gmail.com>
Cc: stable@vger.kernel.org
Link: https://lore.kernel.org/all/20220921181009.oxytvicy6sry6it7@redhat.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/edac/i5000_edac.c |    4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

--- a/drivers/edac/i5000_edac.c
+++ b/drivers/edac/i5000_edac.c
@@ -1250,14 +1250,12 @@ static int i5000_init_csrows(struct mem_
 	struct i5000_pvt *pvt;
 	struct dimm_info *dimm;
 	int empty;
-	int max_csrows;
 	int mtr;
 	int csrow_megs;
 	int channel;
 	int slot;
 
 	pvt = mci->pvt_info;
-	max_csrows = pvt->maxdimmperch * 2;
 
 	empty = 1;		/* Assume NO memory */
 
@@ -1268,7 +1266,7 @@ static int i5000_init_csrows(struct mem_
 	 * to map the dimms. A good cleanup would be to remove this array,
 	 * and do a loop here with branch, channel, slot
 	 */
-	for (slot = 0; slot < max_csrows; slot++) {
+	for (slot = 0; slot < pvt->maxdimmperch; slot++) {
 		for (channel = 0; channel < pvt->maxch; channel++) {
 
 			mtr = determine_mtr(pvt, slot, channel);


