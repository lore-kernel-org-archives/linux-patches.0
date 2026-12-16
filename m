Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797443677;
	b=Q/UqpMUfLDr47x4wUSiCxfXzbgxcUMrQ1oOknY36rX8iaCdxU2oWczAun/bSccxceg74
	 6kzdojurgDslZ6gccBx7GZkEc1bg7wH2fkuqbPjqNCSstjOpJg5nIdKCuPkBAj5M0W8jN
	 2d/JsDCiF6Lt0Hmx9qEEVOV7hRc2rlLoWsAWsfPcR4uVLS8Rcit06BfbtJc88ENBzibYb
	 bAOuK0Z7sH71YykeIlllwfe8sYmeckibkSiRsopA0xLqtLBRsD07XVHlrDvjG6PYxPmgH
	 yLZmL/fUwD252IfL2ghIuk12tEHcEzE8e+YsdZfrYwFLxGpvuB2SOobEkZX58fnACqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797443677;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KYB83bNuG652b8g+XtQ3f8cE6p6MT+EWo3ZkXYLWIAs=;
	b=NuDX/dn4KnS+HovqP0bogPasv2oq+26qeNDqudvPAvB2fN/SkTwnGS4VtKmbdPW1e+Bf
	 gqGk8iXrjdqi52x8g26gznyaT2fo0/q5HbhzhMT3W4Q/o0lawOqYrllJSaJL/sK2Yb51k
	 dHxPfP45iwYFKJuCTn4hqnarETuUeKEVq2iQ1SqVBmWipqSTP5jlUDTNAt5OtEWfX+tLb
	 UT8uuS2IqFGyK9fK4YAHBSnBnWLh/uRZX1ixitiT2YKGcepN6yV8Vy32in7YE6h5bSvgq
	 b7tsz0EjSZ4+YlCScfMltC22JTMVqY3uIFQ9PDlYjMnZizkLalhPd71WU8IlspDV4Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2n0zWFh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F9A606A321;
	Wed, 16 Dec 2026 17:54:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=F2n0zWFh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E23F1F01565;
	Wed, 16 Dec 2026 17:54:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797443676;
	bh=KYB83bNuG652b8g+XtQ3f8cE6p6MT+EWo3ZkXYLWIAs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=F2n0zWFhBiDaGRWZ9Lb2In9YFCPTzWnNVrmK3h/ZQJR9KbNNkHS6QMSZWKLcbasTl
	 SOlaTIxtFilmvlwxZ+R+36+nBpM36a+3WF+j0jguaF2VMn/bTRGYrWXriD/FgXnv6K
	 GLSKSS3hMj4MojDUwej6R7ol6F+LrrdJ2NejO65k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	stable <stable@kernel.org>,
	Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>,
	Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Subject: [PATCH 6.6 471/631] usb: gadget: f_ecm: do not notify from ecm_set_alt()
Date: Wed, 16 Dec 2026 15:50:47 +0100
Message-ID: <20261216145306.577588466@linuxfoundation.org>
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

From: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>

commit dd6b7ab9efa052ee67feb660c98e0c5e9545cfbc upstream.

ecm_set_alt() calls ecm_notify() for both altsettings of the data
interface. So a notification is already queued at SET_CONFIGURATION,
when altsetting 0 is selected, and it waits until the host reads the
interrupt endpoint.

The USB 2.0 LPM ECN (section 2.2.2) lets a device answer NYET to an LPM
request when it has data pending for the host, and DWC3 does so. So
when the host loads no class driver, the device never enters L1.

For altsetting 1 the call is not needed: gether_connect() already
calls ecm_open() or ecm_close(), and both notify. The extra call only
restarts the sequence while the first notification is in flight, so
the host gets two connection notifications before the speed one. The
removed comment calls this a minor disagreement with the ECM spec.

Remove the call and the comment.

Fixes: da741b8c56d6 ("usb ethernet gadget: split CDC Ethernet function")
Cc: stable <stable@kernel.org>
Signed-off-by: Massimo Toscanelli <massimo.toscanelli@leica-geosystems.com>
Reviewed-by: Aldo Ariel Panzardo <qwe.aldo@gmail.com>
Link: https://patch.msgid.link/20261023-ncm-ecm-lpm-v1-2-d01e81fbf460@leica-geosystems.com
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/usb/gadget/function/f_ecm.c |    8 --------
 1 file changed, 8 deletions(-)

--- a/drivers/usb/gadget/function/f_ecm.c
+++ b/drivers/usb/gadget/function/f_ecm.c
@@ -581,14 +581,6 @@ static int ecm_set_alt(struct usb_functi
 			if (IS_ERR(net))
 				return PTR_ERR(net);
 		}
-
-		/* NOTE this can be a minor disagreement with the ECM spec,
-		 * which says speed notifications will "always" follow
-		 * connection notifications.  But we allow one connect to
-		 * follow another (if the first is in flight), and instead
-		 * just guarantee that a speed notification is always sent.
-		 */
-		ecm_notify(ecm);
 	} else
 		goto fail;
 


