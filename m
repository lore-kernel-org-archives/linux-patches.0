Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914530;
	b=R3gPfs1AKxDpd+f5eJbtlec7dDrHpocYn/pp50+myXXUNQywGH9FKAvsmXxq8yHTdC4G
	 JJOo6zO/HGZ177zDZ2M4V8dU6s4FQA5yTRwtVXBX9dqm+ktNDxQAab4F0YU/El6uxj1ia
	 q2EsUzlVDN1Zz0znexCiNjU3pSmj6SSf5m33M4/pin6LSsoFdHnQO3X2MXsamdmHPD0n2
	 NEFZaio7hzeU8D91QEhMRXdMphGb9eBKa43IVhRqsrRyVMejSTaziThaWntl/KdYna8Dy
	 9Q8STgS4a26tRGzLK2/WtvCJ7Gm/FreUW5ELQ4hcVvZpchYYxeK0P39dsERRwJPiy9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914530;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FdHsd6MIxZA7SPhwiRlI/OxMTWt4ef3z/ryeNcKWCSc=;
	b=xMlCSPULKyx96wFR9VBLdLPKYQX2hYlRs9cUkpyyCM8EdHAzHTQTZ+IZZFnuZSi0OSjD
	 EFYOgTE/aBiXL4VtJHLSVbGF+IqMi/tlq44mKl6+iEFFJ6NkuQSsJpYoWa5Dw0xIP4bJC
	 Iw+hsvQLQQMQLYcGDI6iKDTGs9PjmFK8T54CNVwOGmK4mfN6nbRBJwZnRP0KujSdmIA2h
	 vysNP1WJXSu59cnt1M8f4TxA35gJcHIShajsSs4j80Wkq6QsDxYRqo8HOQwhCTl/J7zHF
	 B1sKIRuICbuO6V9lNEjhGgcwYMqZ+2aCCO2S+8CS/77D3NkvGJCR/Oq5Hbz2sWWYafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P2D8MZEA;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B417606A336;
	Thu, 10 Dec 2026 14:55:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=P2D8MZEA
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 35F051F00A06;
	Thu, 10 Dec 2026 14:55:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914529;
	bh=FdHsd6MIxZA7SPhwiRlI/OxMTWt4ef3z/ryeNcKWCSc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P2D8MZEA9L0w+3HrlYiyKP/VN1aZVsC1rK/d08nsh2/0z2eT4QLLlbAVypRZd4pbm
	 pjIbTiZBveGaaZLadKJKKEHYAYRnaylO0NuWOlyFEupnrdgJqYPDm0whGXrdOVc9Ib
	 pAC2oLHVu3qCb0iZk/PZRUARE0qHFDlw616/7M1Y=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	=?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Alice Mikityanska <alice.kernel@fastmail.im>,
	Paolo Abeni <pabeni@redhat.com>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 299/592] bpf: Use the checked TCP header length in the syncookie helpers
Date: Thu, 10 Dec 2026 14:36:10 +0100
Message-ID: <20261210134040.020214478@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134032.263532301@linuxfoundation.org>
References: <20261210134032.263532301@linuxfoundation.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Björn Töpel <bjorn@kernel.org>

[ Upstream commit a4a304f126da4e4bc8122b6cedce4f28b4868e25 ]

Each call to bpf_tcp_gen_syncookie(), bpf_tcp_raw_gen_syncookie_ipv4()
or bpf_tcp_raw_gen_syncookie_ipv6() reads th->doff twice. The helper
first checks that th->doff matches th_len, the header length that the
verifier allowed. tcp_parse_mss_option(), called directly or through
tcp_get_syncookie_mss(), then reads th->doff again to find the end of
the options.

The header can change between the two reads when userspace can write
the memory it lives in. That is the case for packets in the UMEM of an
AF_XDP zero-copy socket, and for values of a BPF_F_MMAPABLE array map.
If th->doff grows from 5 to 15 in between, the option walk reads 40
bytes past the header that the verifier allowed, and faults when the
header ends a mapping.

Pass the checked length to tcp_parse_mss_option(), so that each call
reads th->doff once.

A header that changes during the call can still give another MSS or
cookie, as any rewritten packet would, but the walk stays within
th_len. The helpers that check cookies read no length from the header
and stay as they are. The functions that take the new argument have no
other callers.

Overhead; This costs nothing measurable. A BPF_PROG_TEST_RUN loop that
calls bpf_tcp_raw_gen_syncookie_ipv4() on a 40-byte header takes 136
ns per run with and without this patch.

Found by an AI code review agent, and reproduced in QEMU without
kernel changes. An XDP program on an igb zero-copy queue calls the raw
IPv4 helper on a header in the last 20 bytes of the UMEM, while a
userspace thread flips th->doff between 5 and 15. The kernel oopses in
tcp_parse_mss_option() on the guard page after the UMEM within
seconds. A BPF_PROG_TEST_RUN program with the header at the end of an
mmap()ed array map value oopses the same way. With this patch, neither
oopses, and the test_progs tests xdp_synproxy, btf_skc_cls_ingress,
tcp_custom_syncookie and cls_redirect pass.

Fixes: 70d66244317e ("bpf: add bpf_tcp_gen_syncookie helper")
Fixes: 33bf9885040c ("bpf: Add helpers to issue and check SYN cookies in XDP")
Signed-off-by: Björn Töpel <bjorn@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Alice Mikityanska <alice.kernel@fastmail.im>
Acked-by: Paolo Abeni <pabeni@redhat.com>
Link: https://patch.msgid.link/20261201091755.1130605-1-bjorn@kernel.org
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 include/net/tcp.h    | 8 ++++----
 net/core/filter.c    | 8 ++++----
 net/ipv4/tcp_input.c | 8 ++++----
 net/ipv4/tcp_ipv4.c  | 4 ++--
 net/ipv6/tcp_ipv6.c  | 4 ++--
 5 files changed, 16 insertions(+), 16 deletions(-)

diff --git a/include/net/tcp.h b/include/net/tcp.h
index e3b4ccfc86098..0cb5839682f74 100644
--- a/include/net/tcp.h
+++ b/include/net/tcp.h
@@ -448,13 +448,13 @@ void tcp_parse_options(const struct net *net, const struct sk_buff *skb,
  *	BPF SKB-less helpers
  */
 u16 tcp_v4_get_syncookie(struct sock *sk, struct iphdr *iph,
-			 struct tcphdr *th, u32 *cookie);
+			 struct tcphdr *th, u32 th_len, u32 *cookie);
 u16 tcp_v6_get_syncookie(struct sock *sk, struct ipv6hdr *iph,
-			 struct tcphdr *th, u32 *cookie);
-u16 tcp_parse_mss_option(const struct tcphdr *th, u16 user_mss);
+			 struct tcphdr *th, u32 th_len, u32 *cookie);
+u16 tcp_parse_mss_option(const struct tcphdr *th, u32 th_len, u16 user_mss);
 u16 tcp_get_syncookie_mss(struct request_sock_ops *rsk_ops,
 			  const struct tcp_request_sock_ops *af_ops,
-			  struct sock *sk, struct tcphdr *th);
+			  struct sock *sk, struct tcphdr *th, u32 th_len);
 /*
  *	TCP v4 functions exported for the inet6 API
  */
diff --git a/net/core/filter.c b/net/core/filter.c
index abbe8ed0ec979..70c266bd79795 100644
--- a/net/core/filter.c
+++ b/net/core/filter.c
@@ -7674,7 +7674,7 @@ BPF_CALL_5(bpf_tcp_gen_syncookie, struct sock *, sk, void *, iph, u32, iph_len,
 		if (sk->sk_family == AF_INET6 && ipv6_only_sock(sk))
 			return -EINVAL;
 
-		mss = tcp_v4_get_syncookie(sk, iph, th, &cookie);
+		mss = tcp_v4_get_syncookie(sk, iph, th, th_len, &cookie);
 		break;
 
 #if IS_BUILTIN(CONFIG_IPV6)
@@ -7685,7 +7685,7 @@ BPF_CALL_5(bpf_tcp_gen_syncookie, struct sock *, sk, void *, iph, u32, iph_len,
 		if (sk->sk_family != AF_INET6)
 			return -EINVAL;
 
-		mss = tcp_v6_get_syncookie(sk, iph, th, &cookie);
+		mss = tcp_v6_get_syncookie(sk, iph, th, th_len, &cookie);
 		break;
 #endif /* CONFIG_IPV6 */
 
@@ -8020,7 +8020,7 @@ BPF_CALL_3(bpf_tcp_raw_gen_syncookie_ipv4, struct iphdr *, iph,
 	if (unlikely(th_len < sizeof(*th) || th_len != th->doff * 4))
 		return -EINVAL;
 
-	mss = tcp_parse_mss_option(th, 0) ?: TCP_MSS_DEFAULT;
+	mss = tcp_parse_mss_option(th, th_len, 0) ?: TCP_MSS_DEFAULT;
 	cookie = __cookie_v4_init_sequence(iph, th, &mss);
 
 	return cookie | ((u64)mss << 32);
@@ -8049,7 +8049,7 @@ BPF_CALL_3(bpf_tcp_raw_gen_syncookie_ipv6, struct ipv6hdr *, iph,
 	if (unlikely(th_len < sizeof(*th) || th_len != th->doff * 4))
 		return -EINVAL;
 
-	mss = tcp_parse_mss_option(th, 0) ?: mss_clamp;
+	mss = tcp_parse_mss_option(th, th_len, 0) ?: mss_clamp;
 	cookie = __cookie_v6_init_sequence(iph, th, &mss);
 
 	return cookie | ((u64)mss << 32);
diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
index 2d8d4070d4668..203465c787a67 100644
--- a/net/ipv4/tcp_input.c
+++ b/net/ipv4/tcp_input.c
@@ -4193,10 +4193,10 @@ static bool smc_parse_options(const struct tcphdr *th,
 /* Try to parse the MSS option from the TCP header. Return 0 on failure, clamped
  * value on success.
  */
-u16 tcp_parse_mss_option(const struct tcphdr *th, u16 user_mss)
+u16 tcp_parse_mss_option(const struct tcphdr *th, u32 th_len, u16 user_mss)
 {
 	const unsigned char *ptr = (const unsigned char *)(th + 1);
-	int length = (th->doff * 4) - sizeof(struct tcphdr);
+	int length = th_len - sizeof(struct tcphdr);
 	u16 mss = 0;
 
 	while (length > 0) {
@@ -7229,7 +7229,7 @@ static void tcp_reqsk_record_syn(const struct sock *sk,
  */
 u16 tcp_get_syncookie_mss(struct request_sock_ops *rsk_ops,
 			  const struct tcp_request_sock_ops *af_ops,
-			  struct sock *sk, struct tcphdr *th)
+			  struct sock *sk, struct tcphdr *th, u32 th_len)
 {
 	struct tcp_sock *tp = tcp_sk(sk);
 	u16 mss;
@@ -7246,7 +7246,7 @@ u16 tcp_get_syncookie_mss(struct request_sock_ops *rsk_ops,
 		return 0;
 	}
 
-	mss = tcp_parse_mss_option(th, READ_ONCE(tp->rx_opt.user_mss));
+	mss = tcp_parse_mss_option(th, th_len, READ_ONCE(tp->rx_opt.user_mss));
 	if (!mss)
 		mss = af_ops->mss_clamp;
 
diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
index 5bc7608fa6c59..8475e57b7f6d6 100644
--- a/net/ipv4/tcp_ipv4.c
+++ b/net/ipv4/tcp_ipv4.c
@@ -1875,12 +1875,12 @@ static struct sock *tcp_v4_cookie_check(struct sock *sk, struct sk_buff *skb)
 }
 
 u16 tcp_v4_get_syncookie(struct sock *sk, struct iphdr *iph,
-			 struct tcphdr *th, u32 *cookie)
+			 struct tcphdr *th, u32 th_len, u32 *cookie)
 {
 	u16 mss = 0;
 #ifdef CONFIG_SYN_COOKIES
 	mss = tcp_get_syncookie_mss(&tcp_request_sock_ops,
-				    &tcp_request_sock_ipv4_ops, sk, th);
+				    &tcp_request_sock_ipv4_ops, sk, th, th_len);
 	if (mss) {
 		*cookie = __cookie_v4_init_sequence(iph, th, &mss);
 		tcp_synq_overflow(sk);
diff --git a/net/ipv6/tcp_ipv6.c b/net/ipv6/tcp_ipv6.c
index d8d3a688c0104..e1b8854875a0f 100644
--- a/net/ipv6/tcp_ipv6.c
+++ b/net/ipv6/tcp_ipv6.c
@@ -1300,12 +1300,12 @@ static struct sock *tcp_v6_cookie_check(struct sock *sk, struct sk_buff *skb)
 }
 
 u16 tcp_v6_get_syncookie(struct sock *sk, struct ipv6hdr *iph,
-			 struct tcphdr *th, u32 *cookie)
+			 struct tcphdr *th, u32 th_len, u32 *cookie)
 {
 	u16 mss = 0;
 #ifdef CONFIG_SYN_COOKIES
 	mss = tcp_get_syncookie_mss(&tcp6_request_sock_ops,
-				    &tcp_request_sock_ipv6_ops, sk, th);
+				    &tcp_request_sock_ipv6_ops, sk, th, th_len);
 	if (mss) {
 		*cookie = __cookie_v6_init_sequence(iph, th, &mss);
 		tcp_synq_overflow(sk);
-- 
2.53.0



