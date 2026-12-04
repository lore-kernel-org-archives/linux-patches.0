Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796380661;
	b=TdJ5i1FLpbL+N8TC4miaCJdEYUZno/TDNVvlbOtApPXichncbAPfVShYjQagAzeCEJWe
	 tBuKxEMwJYav8TauOrakEEZmZt8y+N5Lh0+Bfj4WpCCdpf2xDTGmPpn8oxDHKU61H35Fw
	 IZp5RQxgjjkSVgG8O+tDdl5t+gGW4ajQ6Xxmy++Zy/lxPxiaoPBunP1gist29U7AiHlmJ
	 zY8m3JUKH4dPWDXWTdm84NQ2vVrMAMO6mk2CyKnrNQCjvyP8T1Oo2zpf3vGuEDBMF2zE2
	 i7oINISGE7dTbvO5rmXNpnFGiTKWur/8297+IjwPc7eS2QoOFjCs4j8HHLpEN29Bipg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796380661;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BT9o7ii6bVQbIvryPlp9o8P+lYd5LhiO7hNQATrXY6o=;
	b=O1P12bmzeykssthWwLpKowSEcALxKpIrOng/AbproD4gc6ML2MIF80QyvCVO47k9AKTY
	 OdcQbuTJwnEkyEG/CloEDyxvX+ei1kL68+JchNPefes0AWtbSVo3jeZrBG99C0E2VUn6N
	 4LTLHBPE5G38dH6zjs/bORpyWZZ6fcAYrJfqmediO63U8CGgViBeDikgsyEkWWdUNEkyt
	 gT6Wg020pI9SSe6ZftfgX3dXVTtpWK/c5R9b5V2/N6BoQWAwnMnUxBcMS51orzIldZfWr
	 Y/gPMK7SzSfdnNYRfs0y2IHa32GBh5O/lqi7o8WFeXbZ0fYR0WGM7PW8uumsC8LdyzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LM0XSDwG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCD7F606A33F;
	Fri,  4 Dec 2026 10:37:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=LM0XSDwG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4F3241F000CE;
	Fri,  4 Dec 2026 10:37:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796380661;
	bh=BT9o7ii6bVQbIvryPlp9o8P+lYd5LhiO7hNQATrXY6o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LM0XSDwGhS7pUmnC/VBV5fjCr05OQJ8theO0FXlaWy+3Fdc6qdh0WCCu+Yc6SaBV1
	 uwdcezk0Sfe8nagLoqGQiOSem7YtgrN4H/lasH2vhjjhdjUKnww61Jlo6eX/cDVaEl
	 G5IKcaPywH3APUdDyDTlPUlRgl3ATXRM90Qp7xT4=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>,
	Thomas Andersen <phomes@gmail.com>,
	Dave Airlie <airlied@redhat.com>
Subject: [PATCH 7.3 354/742] drm/nouveau: do not return early from a synchronous VM_BIND
Date: Fri,  4 Dec 2026 19:03:38 +0900
Message-ID: <20261204100644.480210712@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261204100635.034361255@linuxfoundation.org>
References: <20261204100635.034361255@linuxfoundation.org>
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

From: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>

commit b1939b201353d803f09a8eb07aa69e44f8441701 upstream.

A synchronous VM_BIND waits for its job with an interruptible wait and
ignores the result. On a signal the ioctl returns 0 while the job is
still queued. Userspace can then use the new mappings before the page
tables are written, and the channel can take an MMU fault.

Wait uninterruptibly. A synchronous job takes no syncobjs, so only the
jobs queued before it on the same scheduler can delay it.

Fixes: b88baab82871 ("drm/nouveau: implement new VM_BIND uAPI")
Cc: stable@vger.kernel.org
Signed-off-by: Mohamed Ahmed <mohamedahmedegypt2001@gmail.com>
Tested-by: Thomas Andersen <phomes@gmail.com>
Reviewed-by: Dave Airlie <airlied@redhat.com>
Signed-off-by: Dave Airlie <airlied@redhat.com>
Link: https://patch.msgid.link/20261117214352.337961-2-mohamedahmedegypt2001@gmail.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/nouveau/nouveau_sched.c |    6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

--- a/drivers/gpu/drm/nouveau/nouveau_sched.c
+++ b/drivers/gpu/drm/nouveau/nouveau_sched.c
@@ -328,7 +328,11 @@ nouveau_job_submit(struct nouveau_job *j
 	mutex_unlock(&sched->mutex);
 
 	if (done_fence) {
-		dma_fence_wait(done_fence, true);
+		/* The job is queued and its VA space changes are applied. It
+		 * can neither be restarted nor reported as failed, so wait
+		 * until it has run.
+		 */
+		dma_fence_wait(done_fence, false);
 		dma_fence_put(done_fence);
 	}
 


