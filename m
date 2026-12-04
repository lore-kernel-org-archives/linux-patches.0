Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796385746;
	b=XTUVRtbXbFMZYbf5XyOyVfsa6pqzFWRRe9lZy3XJOOEzezlhNtvuWa2bssPaDsPvuoFt
	 6v3d2vMpn59TFVKWCWLSeU7dbatbM1ROkQys/SuJWVGlqdaMHx49tR/8PBpUPPIwVGxUb
	 qmAYzVdD689zXxyxGP1m14L7Tjqrw03azM/DcPwoYP4nXWl2LOGLCaj+N8ZHPoSbCR9Ar
	 lQ3jSYdyYaFQpkbu1AgcfyZMOFfr8Arl1VL/8pHvSDcTxoaF7nzuQhWYTMCN9FA4UobdQ
	 iAsjtPHrDNk1EFaxnTzHSwBFb80JB/ixvwMHtmltf337OjVkP/z75RF9sLlN6O9mVqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796385746;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=17y09g8sA6lml/GHW42hLOi9zSqZCxuhUs6UcGKzUTU=;
	b=pdMybF+/ruXoqTHcegGpiU1DYeP8o9OWZw6pFXWu9lykoxDw9OH2oY/FOIQt7NPE5Ctv
	 XpWK4YKNRKb9iptq0Z66tNUzNho93Hc9s587Kjhmgd6NwljzY49aG5UVlANaMjs0TwF+y
	 OvkIrOA//Aw3TNyIv946Sk1QIfxIXio7j+mBuFnRv5lqzoCXgNXF1byNi3SUe9qFFBt2G
	 qnNR200ZhERhSO5oyIsZGiFOH+15eX4ssM6pewMU/gOnNP+EjvcGQyZbYbJK1oIMGHaJs
	 8A/eePuH7+frVEHxbOYS6ZwR/JgGrFtE5cZJhKZEok1tnFEVy/AyCqetAanpN7ey+Yw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dnouGjCd;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F033E606A32F;
	Fri,  4 Dec 2026 12:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=dnouGjCd
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C6001F000CE;
	Fri,  4 Dec 2026 12:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796385745;
	bh=17y09g8sA6lml/GHW42hLOi9zSqZCxuhUs6UcGKzUTU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dnouGjCdECbL8bCKRGsVWgod0HbwrUQRPaMZSTgKbmLheSOTnCIEaOoiDd27hXOGU
	 NzrqWesjLFRejENEkVa7+ly/X6XO5A7KoxsQfjv4gMBtga3VRsD/y13pxRGz5GQkoi
	 FQwX9sZ06QMHBotbWXBcOzZF8rYyfwK6Sy2UVjVU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Jiri Slaby (SUSE)" <jirislaby@kernel.org>
Subject: [PATCH 6.6 0637/1167] tty: fix misapplied compat_ptr() in tty_compat_ioctl()
Date: Fri,  4 Dec 2026 19:01:04 +0900
Message-ID: <20261204100718.648865045@linuxfoundation.org>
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

From: Jiri Slaby (SUSE) <jirislaby@kernel.org>

commit 895dc0eaa2779ff46a0b2a20b5ce9eb0b1125cb2 upstream.

Since commit f0193d3ea73b below, `cmd` was converted with compat_ptr(),
while `arg` was passed to ld->ops->ioctl() unmodified. Fix it so `cmd`
stays `cmd` and `arg` gets converted through compat_ptr() as intended.

Notes:
2) compat_ptr() did nothing to `cmd`, provided it is uint,
1) compat_ptr() is no-op everywhere (was different on s390 before
   8e0b986c59c6 ("s390: Remove compat support")),
3) `arg` might not have been chopped correctly until 8e0b986c59c6. But I
   am not sure why noone noticed all those (7) years (from f0193d3ea73b
   to 8e0b986c59c6)?

Fixes: f0193d3ea73b ("change semantics of ldisc ->compat_ioctl()")
Signed-off-by: Jiri Slaby (SUSE) <jirislaby@kernel.org>
Cc: stable@vger.kernel.org # applicable from 4.20 to 6.18 incl
Assisted-by: LLM
Link: https://patch.msgid.link/63e9d84a1e8e23852423206cf3f8907aafc88f17.1793704520.git.jirislaby@kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/tty/tty_io.c |    3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

--- a/drivers/tty/tty_io.c
+++ b/drivers/tty/tty_io.c
@@ -2983,8 +2983,7 @@ static long tty_compat_ioctl(struct file
 	if (ld->ops->compat_ioctl)
 		retval = ld->ops->compat_ioctl(tty, cmd, arg);
 	if (retval == -ENOIOCTLCMD && ld->ops->ioctl)
-		retval = ld->ops->ioctl(tty, (unsigned long)compat_ptr(cmd),
-				arg);
+		retval = ld->ops->ioctl(tty, cmd, (unsigned long)compat_ptr(arg));
 	tty_ldisc_deref(ld);
 
 	return retval;


