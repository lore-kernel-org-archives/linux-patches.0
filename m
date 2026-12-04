Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796386449;
	b=O4hrtEnzg/tLEPhWl6+p2UNtjn7GNrdKkoaB/uZDFDlqU9gEIqXECwsYcFp3KlkcSclh
	 VdUYd2dPpw15ZXL2UgwoEwodOpYkukbr7XMGs7sPiF3v76bxz/p+k/wOl945jKtz1WHQd
	 PJTPVyUOGuwVluCeBkHfAiM+u6zd4SaT1/yhbj3rOI/1D+Wq8hbN9KxSz0ozFGP2pBObm
	 xiz7nq4SAPxQ2b10bWqwgzteD9x4LH0R+W2sMXBSTnjRp3TULpoMtArs0KWFg+VCT04I8
	 /+z4XLscEylckjE6UcPbZUr9wY3/LsI7eaMeCcSukEau/F1dZVptsoudBu9r9eBseOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796386449;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7ybMhp7wOyx4LAb1OyVTa3w2TQllpPj930ti99U7RQs=;
	b=4kzSz8Di9FOoVhS3/6MrJZ/oKyMIhbGRSFnx2eD1xTa3E+ejpHRn4WL4V3CAB8gqnKy3
	 o+1JPhAGTQ0ADTJKQSHWsUrkSOAj4plUwyRAW3G7tm+vDVW6zE4jdEilSvR36m4HWNGe2
	 6Gvkw2Y66AkAFwemdySZ1XF70mwyomJ2Ve7/ap/QHJYTltWo0jHGEB0lgyVXcDNcLIAHq
	 E/a34pXqw9xB1IBy7e0I/EO3lXFYIE00QfijJXTNVVBDuM5++Rc1KVGToE+jGA7eHRiP7
	 LsH6BlYKjnLTFA7HtsbC35+br0K/5gRWVabJkr6AqoV6LDUBrOAIKbihkdx9EPF48Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uRGCV872;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42A2A606A32D;
	Fri,  4 Dec 2026 12:14:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=uRGCV872
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B18EB1F000C2;
	Fri,  4 Dec 2026 12:14:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796386449;
	bh=7ybMhp7wOyx4LAb1OyVTa3w2TQllpPj930ti99U7RQs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=uRGCV872TCazIunlRxexJD7YOsClCBY/nWcy5kSoomrKUOWLS8a0TA8hq1NMjrbOC
	 oOQOZ/OIGEZVlzyO2EPEN8xJbiiXmltSpk51Bwr1O/r8W1HQy5r6zbXSY+eYEtuJFN
	 jP5r6qwshoFmXZJLrchMI73yRFarBL/AUdEt0rKc=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.6 0966/1167] bpf: Do not allow bpf_d_path() by an id of another BTF
Date: Fri,  4 Dec 2026 19:06:33 +0900
Message-ID: <20261204100727.355147520@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit 1139c7d8ffcd941d4860a75ef37eb1ffd15b4f87 ]

For a program that is attached to a program attach_btf_id is an id in
the BTF of the target. bpf_d_path_allowed() looks for it in a list of
kernel functions, it can match by chance. Do not look at the list when
there is a target program.

Fixes: 6e22ab9da793 ("bpf: Add d_path helper")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261125032938.670542-5-alexei.starovoitov@gmail.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/bpf_trace.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
index 64898a0672006..0c2e85aa11676 100644
--- a/kernel/trace/bpf_trace.c
+++ b/kernel/trace/bpf_trace.c
@@ -953,6 +953,10 @@ BTF_SET_END(btf_allowlist_d_path)
 
 static bool bpf_d_path_allowed(const struct bpf_prog *prog)
 {
+	/* attach_btf_id is a function of the target program */
+	if (prog->aux->dst_prog)
+		return false;
+
 	if (prog->type == BPF_PROG_TYPE_TRACING &&
 	    prog->expected_attach_type == BPF_TRACE_ITER)
 		return true;
-- 
2.53.0



