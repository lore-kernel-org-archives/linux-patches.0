Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796915710;
	b=ucqihhzA5EtZ16pN8ckI0UYX9S7QVmbzL6a6Wt06DbMKO2F+PyDKKpqXfrEgwOChxfmS
	 P4ApayB/IeeS7ZlTb/y0oQqki1Eu0+cc0rnTbu9pSgpArGahQ1H4cRhdHxEUaMO2DUsdt
	 MuBIz56QzEOoGaKj4cfGV+xCBEGwUOEnoMm0kB9la6/iNILZ/2FUgx/ezPhImjPSGF7xb
	 kQLFGN2H/k+/MqeUhcljfqw2tdpthG9RDn1csbQK5gm8onFarXCaQ4hsooS9F357UC/pp
	 m3J/COfGOnG51ZoVieVaQFr9gtomi+lL6gAc0dw43Y59ML+PM6//5u3mMxnrdSoVE/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796915710;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aoaIsRQmU+FegX6CVugKkmpJZ0MFdDmlrrCx50JFVag=;
	b=SE4pVNHVvm6fO8spB5iUScDYpA0ykv8rClImcs2kBUhir32Xvnqx+FnyBPLQuP4ncY/F
	 gr7moUPSR83UUV+kIbeDM+Dx9+xbYx6T7GlsrMVJNxlb4Yh15EFYpUjsSct/4aFO0HjxD
	 t+9NxexZiIQJSLknBaWLMASETmF54F/TmhgoGGkE1S92A4rYnOh9IKW8Ec94+0y1XhRjt
	 JVLe+e2aIVGz5+WmYuKa9xFddQ2SCzT4pARHlhU9BtNUCQEnwOVFWH3pVnVp+hF8owchk
	 sfY4kk+WylV2gnxB3T1oSLLu/K0STgFU8IIqXa+phtKejqhwu8D7JeFTBvEGlBmBWrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MhTrmWpa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F208606A31D;
	Thu, 10 Dec 2026 15:15:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=MhTrmWpa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3A601F00A13;
	Thu, 10 Dec 2026 15:15:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796915710;
	bh=aoaIsRQmU+FegX6CVugKkmpJZ0MFdDmlrrCx50JFVag=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MhTrmWpayY5ma0dBKEytoSYkF6tMdzKhulK8sg2i9oH3wBPL2FNECWrP24M8GiIC2
	 XOiTiP7/YGG3E+8EYmjU97mao5RsS4PT3U+KEQgAPcvYA/PFRFGEN+6VoPnd6Jy8mS
	 ja8DwEWKn8EEpaMRZo8JeHYzrdQtLZMt2sHArxWQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Kaixuan Li <kaixuan.li@ntu.edu.sg>,
	Suyuan Wang <stevewong@hust.edu.cn>,
	Kuniyuki Iwashima <kuniyu@google.com>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 6.6 128/502] net: reuseport: honour SO_LOCK_FILTER in SO_DETACH_REUSEPORT_BPF
Date: Thu, 10 Dec 2026 14:34:36 +0100
Message-ID: <20261210134026.600666771@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134023.102649807@linuxfoundation.org>
References: <20261210134023.102649807@linuxfoundation.org>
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

From: Suyuan Wang <stevewong@hust.edu.cn>

commit 2b63c96c723cad8a69dc01a40789166199c98275 upstream.

SO_LOCK_FILTER lets a process lock the filters on a socket before
handing it to a less privileged one. Once it is set, the existing attach
and detach paths reject changes to the socket's BPF filters with -EPERM,
but SO_DETACH_REUSEPORT_BPF does not check SOCK_FILTER_LOCKED. So an
unprivileged process that receives a locked socket can still remove the
reuseport program, which then changes how packets and connections are
spread over the whole reuseport group.

Return -EPERM from reuseport_detach_prog() when the filter is locked,
like sk_detach_filter() does.

Found with a static analysis tool and checked by hand.

Fixes: 99f3a064bc2e ("bpf: net: Add SO_DETACH_REUSEPORT_BPF")
Cc: stable@vger.kernel.org
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
Reviewed-by: Kuniyuki Iwashima <kuniyu@google.com>
Link: https://patch.msgid.link/20261122-reuseport-lock-filter-v1-1-a3e5324c8d55@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/core/sock_reuseport.c |    3 +++
 1 file changed, 3 insertions(+)

--- a/net/core/sock_reuseport.c
+++ b/net/core/sock_reuseport.c
@@ -731,6 +731,9 @@ int reuseport_detach_prog(struct sock *s
 	struct sock_reuseport *reuse;
 	struct bpf_prog *old_prog;
 
+	if (sock_flag(sk, SOCK_FILTER_LOCKED))
+		return -EPERM;
+
 	old_prog = NULL;
 	spin_lock_bh(&reuseport_lock);
 	reuse = rcu_dereference_protected(sk->sk_reuseport_cb,


