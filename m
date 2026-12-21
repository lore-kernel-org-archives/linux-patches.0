Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797868924;
	b=Swsdlw74Se1aOEK9SSkINr+c5c8OY58bTwqxTrBBPN/cXwAqVHaZz7poapbcK4hvEVlv
	 NDqjKWfU0uX16H9NUjB/e62BdnK6k9t9Q/bWLBMXcjYMNJmpdwMZ+nVEP9uP0yMYSh6CE
	 hQ49bKT4bIZPBRAtWOlrbm8IDY5CdtDiQg8cz0HXZnj0s4kZnd5wciUeWTXl6CnWAp4qk
	 Xevak7qRw7hc8ixywdy9HaK34xrlsQxnfp8r+c2H5IYOyapP/BrwtIt8yiVDLIEph+ZiV
	 nU7aiQEZjocBRMY9DNtitclzeOVW10QZpa8fU4ojq9Mx7RopnbYgooz7zrirKYY/YCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797868924;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:X-stable:X-Patchwork-Hint:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cozPUOxAZsdjx/79ULyzjwAaRJgCNzy3XWot+ca6gUg=;
	b=LSeRKQ8+zmGyEzXO9/JZBZVFHU0+7s8cIl1jcPer+E9mEwe/ruaH3YCokYZXP36F//02
	 AiKPq3Uvwpr92kZ3MdBltnHgn7J7rUcCXQZR7jmA9Gk8MTdpOYrFj/ABOVTCcdYhTySjC
	 NUGqT7DbovhGl51QhgnrcIcdPfR2UMP+8LaNIrgqdUWGiG6CoujGiaFmYH/Sv25k8eP7E
	 MxJ4tquPcNuwdEw7zYOm/0hVCajfzDB0fs6hkp0A+uKyhqW4gkVTJLUrCWbPbQYViFMin
	 rqyX9AQTyfIweYir9xda0QmGWxZ/0QzH4GN+A8USsfx8+rrgelqIDAd48y5L7DxG0eA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b="D/ZY5qud";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17A6D606A337;
	Mon, 21 Dec 2026 16:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=D/ZY5qud
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B3701F000D9;
	Mon, 21 Dec 2026 16:02:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1797868923;
	bh=cozPUOxAZsdjx/79ULyzjwAaRJgCNzy3XWot+ca6gUg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=D/ZY5qudTupu1eXiu3Yu5XaR2lsjMpTupkhb7JsvkNcJB8YeV4S7mzW+NgtRMEBFa
	 FBqkZr309VpeWE1r4GWyV+5IfbQdU6wxfhlzHE2XzARfX86/pwCFwHwY6+p01XVTv5
	 2GjmIwVRisnAcGnS+k29+0CkxIqN11eQuPdv/pkY=
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: stable@vger.kernel.org
Cc: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	patches@lists.linux.dev,
	Michael Chen <michael.chen@amd.com>,
	Alex Sierra <alex.sierra@amd.com>,
	Alex Deucher <alexander.deucher@amd.com>
Subject: [PATCH 7.3 191/359] drm/amdgpu: send MES limit_single_process change on the scheduler pipe
Date: Mon, 21 Dec 2026 16:51:31 +0100
Message-ID: <20261221155110.511335768@linuxfoundation.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261221155105.993400613@linuxfoundation.org>
References: <20261221155105.993400613@linuxfoundation.org>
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

From: Michael Chen <michael.chen@amd.com>

commit 987d1bae6fed2e36e068d7ad8fe176165eac8526 upstream.

MESAPI_MISC__CHANGE_CONFIG was submitted on the KIQ pipe. Force it to
AMDGPU_MES_SCHED_PIPE, which is the scheduler that enforces
limit_single_process.

Signed-off-by: Michael Chen <michael.chen@amd.com>
Reviewed-by: Alex Sierra <alex.sierra@amd.com>
Signed-off-by: Alex Deucher <alexander.deucher@amd.com>
(cherry picked from commit 5b3631cfb2913e817e78ed889f5f3d5fcfff8f0c)
Cc: stable@vger.kernel.org
Signed-off-by: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
---
 drivers/gpu/drm/amd/amdgpu/mes_v12_1.c |    2 ++
 1 file changed, 2 insertions(+)

--- a/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
+++ b/drivers/gpu/drm/amd/amdgpu/mes_v12_1.c
@@ -647,6 +647,8 @@ static int mes_v12_1_misc_op(struct amdg
 			MESAPI_MISC__CHANGE_CONFIG_OPTION_LIMIT_SINGLE_PROCESS;
 		misc_pkt.change_config.option.bits.limit_single_process =
 			input->change_config.option.limit_single_process;
+		/* The scheduler pipe is the one that enforces this. */
+		pipe = AMDGPU_MES_SCHED_PIPE;
 		break;
 	default:
 		DRM_ERROR("unsupported misc op (%d) \n", input->op);


