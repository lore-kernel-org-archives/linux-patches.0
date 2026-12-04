Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386698;
	b=xjQBT/sIa24lGAUFI6m+Gvy5WggWZYbJpMRQuF0tn7Z3FkM/bNj/9RK3hXbVZNlFNzrd
	 HtlE4m6bB8fAp+b+n2zsfr6bvDHf72dUBcthCLK1YLkOYAI4NEKbkiExbWCqIFq8OBUSy
	 xC+j9mYLvH7IK9szU6kq41/1rizMuxE34f3VLYtMGEjbqN4oY+roNJ296Qqh1udje5Ni+
	 dMDfJ9THM12UgcmSCYxX+IkVE65vqGTNe2SOBMMtiDMU4oHwmlF9WY/meVJE+aaK8XZZd
	 adwq2tTX5iFKSaynaJWGriaCIRHqMZlFNoeEPvIh3trSrpniLWMOoEMiRkZO3V6RvDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386698;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=gdBzXwEPGME895dB9vL4sMIiGr6tqg0In+AYZsezanA=;
	b=ljd7CBC+Bl1ax/mXaql2LwglPi2ZHJk/SgLEq0dqreUeqXwqOPp9Vz6+BqGdLpIDYLEg
	 UeQCJqst+Hf9apWMtZY9mrVLcCyZpO9himDCn7jyz+EpS858s4F+xj7WSq/JwX47JVygn
	 yMNlyAXCbPjGPpQcMRoqahPtT1TcAzjSTnLLBPmL79bQGXJHlMxaM66wbmMjEFsXPfFHg
	 7hhROFNS//SDyShhDcPXbzKndunkQU9IfX5QDfPZW4NFLUWwgf/lpGni0mhkrmBQHFOj7
	 n6kmf8Whqs2fwPgo2og+0o6grfiKQS9zGphfV23BJF/DMhTZ8flGhBe6VRjaaUnvwlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oDPQ6mu1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53F2E606A330;
	Fri,  4 Dec 2026 12:18:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=oDPQ6mu1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C19D11F000C2;
	Fri,  4 Dec 2026 12:18:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386698;
	bh=gdBzXwEPGME895dB9vL4sMIiGr6tqg0In+AYZsezanA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oDPQ6mu1uD0fiPnSMqy3G/9W4dYtA0arO4NHOWlsWqI99F797GsNp/Xvt76uSRxAy
	 s8ti28DlC6NH48Q1P64V8CHBrwD2DYXCcQihk2hvu59KvWciMpSXt9VJH+ATNxMHYO
	 Mf80RevukprFPqjN0cIo9j8+OOrotWQfN+TZBKIk=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Aristeu Rozanski <aris@redhat.com>,
	Andrew Luebke <andrew.luebke@gmail.com>,
	"Borislav Petkov (AMD)" <bp@alien8.de>
Subject: [PATCH 6.6 1023/1167] EDAC/i5000: Fix slot number passed to determine_mtr()
Date: Fri,  4 Dec 2026 19:07:30 +0900
Message-ID: <20261204100728.851159292@linuxfoundation.org>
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


