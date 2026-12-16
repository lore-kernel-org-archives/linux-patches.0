Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797434799;
	b=3M2gJMRO4EW4q+uLC614/im/ejBQiqg+uI+vRCKoerj+wennSrkw7QYIzd6Xvup1+hn6
	 s9ZoHfoKycxTuAC3Gl962avlBeyIn2muYWxNV+2K3xYWfykKErmjCod5Bao7LyKf1MWNu
	 84VZ3FQbvoT5pAkJQCTsSWXzjItuFp0w0lnGYPAL2LeD48XS2Vjv3CDrVzKLxlRkiTQHc
	 YVgkRLfz1UHwibxuPNbm+uIJ/kCVRYuvCknyC9EktBquTZMm+KcbT3XzgCQ6F2AA/ABL3
	 jmar8HmJzqL7iVCCC8JteEYdVT0S7VOpGzDOxXOpNSGJkWipkYltkKZJ8Ve5iu0hNDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797434799;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o1cWI1DnpmtbsQFOFP+UshOOudbsXiHKwB4pKDkEZQ8=;
	b=O73IFVjYw8d7K8ekr+NRxcGxCGMuuuzGeHFsMgc55f4JuxGvxxQfsXxVWY6O7Kwv2v/a
	 e2dSvmMZvul9kYlyhsY+SGdLoNC4hW3WFIYilnv6Yvp1I6pruXdh6RcH9vs8YmlQ4M74W
	 M9zeKUTb8SVjwkQQ8n1A0F7FA9MokCpuoUN+e3Uj3jiQdIlmJ60vqiGtHPqwsbTLeeztM
	 rVUK/nSrTFQBPUBeO4wIEBmEeB0H1a1MRRuhj4M/IYlbfQMddtJFmysRhR3pF8tY1eDU8
	 kw/WnTp55cwDavfnjIX4lLDHzVUt8fXl5zhCg4uORPa50y4mabXjTvcLp7vU9ORsfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iWD0a+uc;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34644606A31D;
	Wed, 16 Dec 2026 15:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=iWD0a+uc
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 894D41F00936;
	Wed, 16 Dec 2026 15:26:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797434799;
	bh=o1cWI1DnpmtbsQFOFP+UshOOudbsXiHKwB4pKDkEZQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=iWD0a+uc06BrQFnZaBLJp5B1flvQLdOUPxxHkx1OKTakqF8utenOrFQW7Q5Fs8xkV
	 v+QbR5LaJDeAsgCIdzuxJugVpEcjSHL8T6L7wfGrhrY52awD+xl9e2tmn94/PBh/sf
	 CLlyXtYJl8+7BOxuK4D2OtZxuC9kkQOF1YC1EcyQ=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Vega <vega@nebusec.ai>,
	Ruide Cao <caoruide123@gmail.com>,
	Ren Wei <weir@nebusec.ai>,
	Willem de Bruijn <willemb@google.com>
Subject: [PATCH 7.3 0473/1124] ipv6: udp: revalidate flowlabel after ancillary data
Date: Wed, 16 Dec 2026 15:43:34 +0100
Message-ID: <20261216145354.318738306@linuxfoundation.org>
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

From: Ruide Cao <caoruide123@gmail.com>

commit 3a2fdc77a6885bc602d4664b327e8f07aa7ff88a upstream.

udpv6_sendmsg() looks up the flowlabel named by sin6_flowinfo before
parsing ancillary data. An IPV6_FLOWINFO cmsg can then replace
fl6->flowlabel, but the ownership lookup after ip6_datagram_send_ctl()
is skipped when a flowlabel reference is already held. An unprivileged
UDP socket can therefore name a label it owns in sin6_flowinfo,
override it with another socket's exclusive label in the cmsg, and
transmit the exclusive label, while fl6_merge_options() still uses the
options of the stale label.

Release the old reference when the final label differs from the one
already held, and look up the final label before transmission. A cmsg
that keeps the same label, or a connected socket's default label
overridden by an owned label, behaves as before.

Fixes: 1da177e4c3f4 ("Linux-2.6.12-rc2")
Cc: stable@vger.kernel.org
Reported-by: Vega <vega@nebusec.ai>
Signed-off-by: Ruide Cao <caoruide123@gmail.com>
Signed-off-by: Ren Wei <weir@nebusec.ai>
Link: https://patch.msgid.link/9aaca54ab8555a48300d2847a02520694fd4bcbc.1795693858.git.caoruide123@gmail.com
Signed-off-by: Willem de Bruijn <willemb@google.com>
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 net/ipv6/udp.c |    5 +++++
 1 file changed, 5 insertions(+)

--- a/net/ipv6/udp.c
+++ b/net/ipv6/udp.c
@@ -1638,6 +1638,11 @@ do_udp_sendmsg:
 			fl6_sock_release(flowlabel);
 			return err;
 		}
+		if (flowlabel &&
+		    flowlabel->label != (fl6->flowlabel & IPV6_FLOWLABEL_MASK)) {
+			fl6_sock_release(flowlabel);
+			flowlabel = NULL;
+		}
 		if ((fl6->flowlabel&IPV6_FLOWLABEL_MASK) && !flowlabel) {
 			flowlabel = fl6_sock_lookup(sk, fl6->flowlabel);
 			if (IS_ERR(flowlabel))


