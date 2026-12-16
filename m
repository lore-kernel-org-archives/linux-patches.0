Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797438181;
	b=QVM4t8uSRolntDrHcJ9U3izBP8Cs6xJycVWocIqDXV0HCjvFtamjBv+uKb4j45hx4e5I
	 qYyMZ0qHDh6Hqu/U4g5inuWdlT47SJYT7HZWkhSBvoVWcaCA0ag0ta3ex62Syi3QL+LfQ
	 NxDwpFi74Vkq8BCmA1Z1eDcdVBZXM98EX27vsGGw/8icEGbS1p/d0BvJoIS4TWpi/dfmt
	 IMev19VRrTZhF6j8+iO2wKjs8zKHC/CtZHriT2VD2iA30eStfcgbaba7VFraXg/no6+5Y
	 8fTEWGeKAYZgN/Mt1LZplc3SkIqpGZeLeOnZIaNSxPmgGJrEybROCyNnC4yJ/ca69qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797438181;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JzKm7sfWis7vyHThhCAiZ/c7S12L7OCXLsXh7XEJwwk=;
	b=ThgmqBuVt4ud9693qA5UYRJFUKqAxtiR+w/K9MEowSOnxZR05u6gyPutXCTgBenPM7YH
	 e8np8rKrjEqZHtXZo9Iil1I9NfNwIZ6iQ9HSM9eeouuvOf+l8pai2YNcpollkBUqpg8y6
	 09t3V1cSsQDll0afoEPEnAWR1Rc1paedqnmeR6rYaBe6gd0WFm84XGymR8768NobT6D0E
	 CZHXvEtOxFy8EumU11o4COyWM90AtDv9v9WEj0W2SxFNh984P/sZQchLuCNWCU1O/s4+C
	 22983ur3Yikz9p4RgpGWDyDq2VLw80bDflxhCWiOVLoi5+vaz82uIi+qRq8BoQSxpxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2U5DlsO1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21ED9606A320;
	Wed, 16 Dec 2026 16:23:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=2U5DlsO1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9CA871F00936;
	Wed, 16 Dec 2026 16:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797438181;
	bh=JzKm7sfWis7vyHThhCAiZ/c7S12L7OCXLsXh7XEJwwk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=2U5DlsO1bFq/KSYiQH+962V0OPqC+BJQaRMiRL864RngOs1IDF7FRWcm/hPCTMeXn
	 sQw2LMEJradmJL3VB2OA85eSVyz82cPuGEiSWOkeQQ/ZuY9ZNLitcFbqLHk11csCcU
	 3CUEabBanSm4BN2AIh+JWUSqMc6llqT8jOUG/FvE=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Sergei Nizovtsev <snizovtsev@cloudlinux.com>,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 251/986] bpf, lsm: Mark backing_file_alloc/free LSM hooks as untrusted
Date: Wed, 16 Dec 2026 15:41:50 +0100
Message-ID: <20261216145335.420765972@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216145329.350441726@linuxfoundation.org>
References: <20261216145329.350441726@linuxfoundation.org>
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

6.18-stable review patch.  If anyone has any objections, please let me know.

------------------

From: Sergei Nizovtsev <snizovtsev@cloudlinux.com>

[ Upstream commit ab86b62012b9e046b9b7d7f4b637e31eab273549 ]

The backing_file_alloc and backing_file_free LSM hooks get the backing
file as "struct file *backing_file", but its f_path is not populated
while they run:

 - security_backing_file_alloc() is called from init_backing_file() in
   alloc_empty_backing_file(), before vfs_open() sets f_path, so
   backing_file->f_path.dentry is NULL;
 - security_backing_file_free() can run for a backing file whose open
   failed and whose f_path was already cleared.

Neither hook is listed in untrusted_lsm_hooks, so bpf_lsm_is_trusted()
lets BPF LSM programs use the argument as a trusted pointer.  A program
attached to lsm/backing_file_alloc can pass &backing_file->f_path to the
trusted-args kfunc bpf_path_d_path(), and d_path() dereferences the NULL
dentry on the first open of a file on overlayfs.

Add both hooks to untrusted_lsm_hooks, next to file_alloc_security and
file_free_security, which are listed there for the same reason.  The
program above is then rejected at load time with "R1 must be referenced
or trusted".

Fixes: 6af36aeb147a ("lsm: add backing_file LSM hooks")
Signed-off-by: Sergei Nizovtsev <snizovtsev@cloudlinux.com>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261111203614.1221188-1-snizovtsev@cloudlinux.com
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/bpf_lsm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/bpf/bpf_lsm.c b/kernel/bpf/bpf_lsm.c
index 116c91680cc7a..86ec307a03681 100644
--- a/kernel/bpf/bpf_lsm.c
+++ b/kernel/bpf/bpf_lsm.c
@@ -387,6 +387,8 @@ BTF_ID(func, bpf_lsm_bpf_map_free)
 BTF_ID(func, bpf_lsm_bpf_prog_free)
 BTF_ID(func, bpf_lsm_file_alloc_security)
 BTF_ID(func, bpf_lsm_file_free_security)
+BTF_ID(func, bpf_lsm_backing_file_alloc)
+BTF_ID(func, bpf_lsm_backing_file_free)
 #ifdef CONFIG_SECURITY_NETWORK
 BTF_ID(func, bpf_lsm_sk_alloc_security)
 BTF_ID(func, bpf_lsm_sk_free_security)
-- 
2.53.0



