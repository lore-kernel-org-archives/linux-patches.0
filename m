Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914599;
	b=eMlh6ZdmCEPqRFHOXfjKqR0jyK1p2VqUA9Z3AlbseXANFW75SLBEJaJWdYIOMdJiFwwR
	 gwsZPhkcBM2/v50d92KuhaBj8tD892Miz3OPvGvHaBMOXdJgkY+SoSKXBk1U70mF3la4n
	 EMPpcghCpraJUHqyPH/XztgYwFWM7QjGKe27tNi28wCGNF89FIauadyL/lm/6LpvBgbJJ
	 dE+HCHgEHx0cbyarsoK4YJHJiGa1Wwu1eJy69LTg6WwMXJ4PNh193Ba+L4P3OvcdKEhm1
	 QUcUXLSa3N901HtRoW2XuYLBhXWmIa1QDGeXxKSkna+SRk1UN7DnqSNG0zs6bGBd5tw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914599;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Z1kYHnZHEkYv4uFdv10df0LHevC9yJZ6T8v/EiWiJwQ=;
	b=Ftb5GMaFuIumo+Fev4Z1m8DmMSMrnZpvlX5I3ZJ/9vFzi2QJ9j4B0vJaBx7FaL9Tt91W
	 pcNjDQv/uTeX6P/sNWpvmxez2abI7xrP341ytQs4QCfbbccA48MUhYowOr83wuHjc/5Hg
	 di+QqMDm2goKJaz701WiT1CN8GjdZwTSpYRN/G6lBHxYPbERZz/X1T0KKkFvFyy5acabN
	 AFOyOUhboSfVY6gDzkCGYKWoPKK6/6EDszO27GcS7qiI5vvxEeac0g3nZXSXkQ8msv6N0
	 HvMw+DEyR5KCld6URD35/aqlrzIiLpKzG69di15vfBLIOo9VLGTpRRQTDa5rMadLAvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KGavIouy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CC9F606A31A;
	Thu, 10 Dec 2026 14:56:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=KGavIouy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9BDCE1F00A1A;
	Thu, 10 Dec 2026 14:56:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796914599;
	bh=Z1kYHnZHEkYv4uFdv10df0LHevC9yJZ6T8v/EiWiJwQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KGavIouy2T7/TGT8HPI7OzXG9hgzwdqDoPfC/wzkHj6UvwmJH43r1lrvYvVS/KieF
	 1nlH+2aAlGu/BDxZTZzSvHsLrri5amTi9btFeQefCW3g9Joj4n8oraYqMEdPn90dQj
	 vCVjVoaUbKbEyFC45dbYu0M9DdWppU40+likDzBU=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.12 325/592] bpf: Set a dst for test runs of lwt_in progs
Date: Thu, 10 Dec 2026 14:36:36 +0100
Message-ID: <20261210134040.657098807@linuxfoundation.org>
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
Content-Transfer-Encoding: 8bit

6.12-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit c1ca06e48e8848743fd876a1dc6b0f57bc76d23e ]

When an lwt prog runs on a route, the skb always has a dst. To push an SRH,
bpf_lwt_push_encap() reads the device from this dst. But
bpf_prog_test_run_skb() sets a dst for lwt_xmit progs only. Thus the helper
dereferences a NULL dst in a test run of an lwt_in prog.

Set the same dst, ip6_null_entry, for lwt_in progs. When IPv6 is disabled
or not built, their test run now fails with -EOPNOTSUPP too. An lwt_out
prog cannot call this helper.

Fixes: fe94cc290f53 ("bpf: Add IPv6 Segment Routing helpers")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-18-alexei.starovoitov@gmail.com
[ sashal: Changed the lwt_xmit condition to also match lwt_in; the surrounding IPv6 guard context differs in this tree (ipv6_bpf_stub check instead of ipv6_mod_enabled()), but that code was left untouched. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 net/bpf/test_run.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/bpf/test_run.c b/net/bpf/test_run.c
index a287e8fb8b89f..d52946de1d806 100644
--- a/net/bpf/test_run.c
+++ b/net/bpf/test_run.c
@@ -1164,7 +1164,8 @@ int bpf_prog_test_run_skb(struct bpf_prog *prog, const union bpf_attr *kattr,
 		skb->ip_summed = CHECKSUM_COMPLETE;
 	}
 
-	if (prog->type == BPF_PROG_TYPE_LWT_XMIT) {
+	if (prog->type == BPF_PROG_TYPE_LWT_IN ||
+	    prog->type == BPF_PROG_TYPE_LWT_XMIT) {
 		if (!ipv6_bpf_stub) {
 			pr_warn_once("Please test this program with the IPv6 module loaded\n");
 			ret = -EOPNOTSUPP;
-- 
2.53.0



