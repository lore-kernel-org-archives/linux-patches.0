Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796388727;
	b=duhmlMJ4ZscZwf7ipwFP2+hdmh+C14oTxrzw+K3yCOrhE4txNsyGzXg5MVsrHElbU5Ex
	 5GHFPFfo/gMLLCL3S9Vko3o4rF916KmB4sekiwFQX053QGaPrlXm4e/gvl8uVc2ylJmDy
	 MK788PxPGbvKvdfW2SRgLb0pKjQoH4Wum2x4lXHgDBsNsnUUXDehUdoEFqgL0JDdxPPSf
	 S6C4gn/gMLroHGiJUZPZlA0ouz9zc4FCqItW2WadPipNw4m1ctMt72wRYQSiVywtQWXw2
	 /Yl/emGJA+DeoxOcrUmfFXnKumuo4TXzXw10iJCk41dp6x7epSasqlpb4usZqlGO98w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796388727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=SX8E60D+Jubr+tcA3wR7C5oWZso+B8sWR9bbaYLs10I=;
	b=quCOXf2hr6Qm9bi+I0LGcBFOMapaqqhA3qwh9df+G1d+ARtKSgHPnigXFUtQpUzVQ75b
	 nxk5QOfxtEheAr4M7IRZz/lzvjnhLIHOvs1DZwCALXLaRwuEYBOAqvXPXjce/TkRK50Vo
	 TWobg+JO/ACcq90qs4qjzFDNtR7k2Mv07IYBgyCkNi9MheWG44MhTvN6YGZTpRrA+diT2
	 XMHTd3x0MvPVHgyf2CCW6B0zznxIoxFUeuDin5wTrjbegylvJjADpn9Fzfr5tWAv3mXkZ
	 MA/vp0BC6CWGEor5efkX12B/MbNTrweXroEfB3Y8umHegh9bj/Zvl/IZAh309M5W1fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lnehuktq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53B7E606A32C;
	Fri,  4 Dec 2026 12:52:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=lnehuktq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CDD21F00936;
	Fri,  4 Dec 2026 12:52:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796388727;
	bh=SX8E60D+Jubr+tcA3wR7C5oWZso+B8sWR9bbaYLs10I=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=lnehuktqQ/1IYN60GwM82cNVlnPW00lAD5dv0wclaBOjQOFmTztbiK+CWDk8jM76J
	 iBBIXBxcjfcSdWNeWDWJ6T0gzCTjP5MXK+cfa7I5nU8ELVwXIhkx31jGNyYNWoY89x
	 YzujauTNzbVEISb9BNPU7DZWaRyp8kYt8xFH+FRI=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	"Masami Hiramatsu (Google)" <mhiramat@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 0730/1059] tracing/probes: Reject array count on non-dereference string sources
Date: Fri,  4 Dec 2026 19:04:21 +0900
Message-ID: <20261204100702.880459215@linuxfoundation.org>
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

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

[ Upstream commit 0941144ebeaf3ce46c80711f00e935921eb28b21 ]

The runtime array loop (FETCH_OP_LP_ARRAY) for string types requires a
preceding memory dereference instruction so it can advance the pointer
address on each iteration. Non-dereference string sources such as $comm,
immediate strings, and eprobe event fields cannot be indexed as pointer
arrays, but finalize_fetch_insn() still accepts an array count on them
and emits an invalid FETCH_OP_LP_ARRAY sequence.

Reject string array counts when the preceding operation is not a memory
dereference.

Link: https://lore.kernel.org/all/179455855309.403392.4197028577158545202.stgit@devnote2/

Fixes: 40b53b771806 ("tracing: probeevent: Add array type support")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
[ sashal: Added a check rejecting string-array counts on non-dereference sources, inlined in the parser with goto fail, plus a FETCH_OP_TP_ARG case in the fail: cleanup to free the string. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_probe.c | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_probe.c b/kernel/trace/trace_probe.c
index 9fdd0cbf50143..c1d12d56af124 100644
--- a/kernel/trace/trace_probe.c
+++ b/kernel/trace/trace_probe.c
@@ -712,6 +712,12 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 			 * For the symstr, it doesn't need to dereference, thus
 			 * it just get the value.
 			 */
+			if (parg->count && (code->op != FETCH_OP_DEREF &&
+					    code->op != FETCH_OP_UDEREF)) {
+				trace_probe_log_err(offset + (t ? (t - arg) : 0),
+						    BAD_STRING);
+				goto fail;
+			}
 			code++;
 			if (code->op != FETCH_OP_NOP) {
 				trace_probe_log_err(offset, TOO_MANY_OPS);
@@ -784,7 +790,8 @@ static int traceprobe_parse_probe_arg_body(const char *argv, ssize_t *size,
 	if (ret) {
 		for (code = tmp; code < tmp + FETCH_INSN_MAX; code++)
 			if (code->op == FETCH_NOP_SYMBOL ||
-			    code->op == FETCH_OP_DATA)
+			    code->op == FETCH_OP_DATA ||
+			    code->op == FETCH_OP_TP_ARG)
 				kfree(code->data);
 	}
 	kfree(tmp);
-- 
2.53.0



