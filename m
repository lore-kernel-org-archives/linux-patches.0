Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796913172;
	b=D7ACALmzrViMIlk8Ew7CZTr3aovCf6BVWT4MGT24Vk08YyNbGeuzwa5zFEkdNBN6QCIE
	 c1ywcnIZlIxrCYx+m7Suj64wli80GW9wUVLhyAgzUNfaGgnHXXScabhIr/7i8HGktv73j
	 pRnU1kAlbGMPHPq5Sim9W4UjQtk59SqmxGD7shMkwx8WWdCQgyLtPh9F0U9yozbR4AKBB
	 Cj/9/BjtUweWm/FwPORmGtvrM6LuIo8XcEQSBMa4iVeYV5JHhPTFLIss1HJAVgsX8T2IK
	 5SCFp0sOi4BRZKhzn3Kd7PYY/uSR0B6S/drGXKvB4kTQVL3YcGozMEuG/j8l66PFoLw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796913172;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cd2xN3tBCeJw4wV0qWABaDEit6syjITKniCiZNtht+0=;
	b=SChv/XPlabsU0TQjup6aDInppA8Xh2MuvdpGOv8QZFhyu/bihnRymtTPatZyoXGONUIr
	 uFfgYC2xASa1L/0jHllzU3WzkoVLFHE+k5caU9NRW3KPir8fREFhrTZSiFBn2VeOBoSfv
	 5y8Td9QIiUdmDIsnTkks8WdAwDiLvdW8u4/6Hb09VOq/DcTBvBX0f+8DdMTucpP9+Jx3I
	 8JJ5N8CexIGpHXjb2zOE6jAQXd+VGhKpZxuqlv8nofc/LBirdrGUU8ebvB0+5CmCyEepd
	 oUY2VcR5e9gtgMUVcV7awFW+C74wpdzhma+OGbbGkW7d1WpQs7Mh7YBnX/00FjHF5hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m7YWjNdV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B6D4606A31A;
	Thu, 10 Dec 2026 14:32:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=m7YWjNdV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF2871F00936;
	Thu, 10 Dec 2026 14:32:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796913172;
	bh=cd2xN3tBCeJw4wV0qWABaDEit6syjITKniCiZNtht+0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=m7YWjNdVxqa54mpFe9OcePfBkz6sAXigLc8x/NbbJn84qQZTd/hkQzixc8Boho8nl
	 uN4EzjonGkClf5ZDqLl5iFRxJViQziCkRpWblAJ9RQR7kiDJEfCQbv1z/6IpEWtC+6
	 1KeQkcIib93zDLQXfq4qPyol82uyqrgJgdUSLf7k=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Alexei Starovoitov <ast@kernel.org>,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 6.18 419/588] bpf: Undo insn aux changes of a failed speculative path
Date: Thu, 10 Dec 2026 14:38:11 +0100
Message-ID: <20261210134042.611993672@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210134031.977578958@linuxfoundation.org>
References: <20261210134031.977578958@linuxfoundation.org>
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

From: Alexei Starovoitov <ast@kernel.org>

[ Upstream commit fa84f87e42af9ffa3f777d4ea3b8c4f82a5a7436 ]

If a check fails on a speculative path, do_check() adds a nospec before
the insn and ends the path. The check can have written nospec_result
and ctx_field_size of the insn already. The other paths can use the
insn with another type of pointer, so these values do not apply to them.

Save both fields before the check and restore them.

Fixes: d6f1c85f2253 ("bpf: Fall back to nospec for Spectre v1")
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Link: https://patch.msgid.link/20261126033816.4124847-2-alexei.starovoitov@gmail.com
[ sashal: Adapted the hunks to this tree's do_check(), which has extra stack-write-marks handling and an int err, marks_err; declaration, because the cherry-pick conflicted on context. ]
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/bpf/verifier.c | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index a7fef5fec5ecb..fb24eb21526bd 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -20716,7 +20716,8 @@ static int do_check(struct bpf_verifier_env *env)
 	for (;;) {
 		struct bpf_insn *insn;
 		struct bpf_insn_aux_data *insn_aux;
-		int err, marks_err;
+		int err, marks_err, ctx_field_size;
+		bool nospec_result;
 
 		/* reset current history entry on each new instruction */
 		env->cur_hist_ent = NULL;
@@ -20811,6 +20812,8 @@ static int do_check(struct bpf_verifier_env *env)
 		if (state->speculative && insn_aux->nospec)
 			goto process_bpf_exit;
 
+		nospec_result = insn_aux->nospec_result;
+		ctx_field_size = insn_aux->ctx_field_size;
 		err = bpf_reset_stack_write_marks(env, env->insn_idx);
 		if (err)
 			return err;
@@ -20829,6 +20832,8 @@ static int do_check(struct bpf_verifier_env *env)
 			 * markings for alu sanitization.
 			 */
 			insn_aux->alu_state = 0;
+			insn_aux->nospec_result = nospec_result;
+			insn_aux->ctx_field_size = ctx_field_size;
 			goto process_bpf_exit;
 		} else if (err < 0) {
 			return err;
-- 
2.53.0



