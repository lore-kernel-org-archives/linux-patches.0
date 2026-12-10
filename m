Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917366;
	b=LLdOaIRrZ9AUZmzcrFdz9ckmAkY2JamCxl2FoexfvjQgZ03W2SwRqIqk0A/dOhAjyrjA
	 8ucE3i3Rf5YK5ZR5ZT6BZ6NJzs8W0Ii4mqagyz29YXPnDaJxMsV7/ByVGnJvfkRo+SAnf
	 7yfbK+bNxy5kzki9uEoXUhQ3+du+S6uHyFo/+uokHXUstSQMvkA4RGBVmPRGuIEsMGLHx
	 1QEa4b+/+V6biAOhA22Z+oenXgHVTUUlP2liB3LfgmkLpQIDp1OvLVTIEbCsbCGjo/sOj
	 IuRVmJ9ahiX8C4qTisl0qzKekcMGqzLf0bzgU1zSFclfBmrQhw4WkBve1j5XjxQrIAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917366;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=zMOzjIGemLaIIWlebonsRdlRzBGiP1GUiX1xcU5WNjY=;
	b=Bu0K28gO5M5agZVZjXfiUGKHDiOwTHbrkJxY4RH0ow+fEggtEymdaeNcRbfUySBNezgm
	 fh2tNKel0kqsYEQMex9UlWFiRxdnbpbgSE97tPJXkaccVz09ZdeTU76Wp9xn2DhEF3PWI
	 STgzONYFWPGd8iKtegs7c7ky7SeRtdFuat0IHVTLSTzVMzMpMv9dUGfKV8rK5SCi5Iu36
	 4jkQtXlMtyL0/WUV1ezBriaxQa06j7nKaBBokLXVKCftDKUglvW3qinXn8ikqLWKHzULL
	 C51P41P4w0bO6rmETikopqdJwjBFYGMdkarTTvPQdquaIf041t/vN+UfCsFyTiFtxdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QaIOwFRU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4428606A325;
	Thu, 10 Dec 2026 15:42:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=QaIOwFRU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C1231F0092B;
	Thu, 10 Dec 2026 15:42:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796917365;
	bh=zMOzjIGemLaIIWlebonsRdlRzBGiP1GUiX1xcU5WNjY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=QaIOwFRUSa/QNWb8bdqbr18aphVi732ZduBd2ctewwkBsodKLIk8XGWGuBzni1UgR
	 1L2LtnP2HVl5Jt4ohVcY9V7YbtMGQWCCxmnSQsMpi4Q9FL2uSMCcyWdSZowLibLCo1
	 h93AJ7NVsOKWLDUlhJwHyNixrkuEaeRb5kTjtw0M=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Chris Mason <mason@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.1 204/443] bpf: Require prog fd or capability for cgroup detach
Date: Thu, 10 Dec 2026 14:36:47 +0100
Message-ID: <20261210134025.559780916@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134019.829754986@linuxfoundation.org>
References: <20261210134019.829754986@linuxfoundation.org>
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

From: Chris Mason <mason@kernel.org>

[ Upstream commit 2962329f7c86fc51c177d4049c0f15a95ebd270c ]

Since the commit below a cgroup prog detach does not require CAP_NET_ADMIN.
The fd of the attached prog gives the permission instead. But the detach
requires this fd only with BPF_F_ALLOW_MULTI. Without this flag a cgroup
has only one prog per attach type. Then find_detach_entry() returns this
prog and does not compare it with the prog of the caller. Thus the kernel
detaches this prog for a caller with neither the fd nor a capability.

Compare the two progs. If they are different, require CAP_NET_ADMIN or
CAP_SYS_ADMIN in the initial user namespace. The error is -EPERM. A detach
from tcx or netkit without a prog fd already requires these capabilities.
With BPF_F_ALLOW_MULTI nothing changes.

Without these capabilities, a caller of bpf_prog_detach() of libbpf must
now use bpf_prog_detach2() with the fd of the attached prog.

Fixes: 2c78ee898d8f ("bpf: Implement CAP_BPF")
Signed-off-by: Chris Mason <mason@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261101190535.1454146-14-alexei.starovoitov@gmail.com
[ sashal: Replaced the missing bpf_net_capable() helper with an inline !capable(CAP_NET_ADMIN) && !capable(CAP_SYS_ADMIN) check in find_detach_entry(). ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/cgroup.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/kernel/bpf/cgroup.c b/kernel/bpf/cgroup.c
index 3140fb0950771..2d3c7bb369a10 100644
--- a/kernel/bpf/cgroup.c
+++ b/kernel/bpf/cgroup.c
@@ -900,9 +900,15 @@ static struct bpf_prog_list *find_detach_entry(struct hlist_head *progs,
 			return ERR_PTR(-ENOENT);
 
 		/* to maintain backward compatibility NONE and OVERRIDE cgroups
-		 * allow detaching with invalid FD (prog==NULL) in legacy mode
+		 * allow detaching with invalid FD (prog==NULL) in legacy mode.
+		 * Without the FD of the attached program the caller needs
+		 * CAP_NET_ADMIN or CAP_SYS_ADMIN in the initial user namespace.
 		 */
-		return hlist_entry(progs->first, typeof(*pl), node);
+		pl = hlist_entry(progs->first, typeof(*pl), node);
+		if (pl->prog != prog &&
+		    !capable(CAP_NET_ADMIN) && !capable(CAP_SYS_ADMIN))
+			return ERR_PTR(-EPERM);
+		return pl;
 	}
 
 	if (!prog && !link)
-- 
2.53.0



