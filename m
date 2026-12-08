Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796751205;
	b=iWMSxYDTAfF9ErBOJTi1Fr9HkrurX5kPS0gsckPBUA5ZbNFt0coIMgdOBjFdEKRMSOH7
	 fByvO2IADOyVpnfceo0vrFi8HayXSo9/kjjEKsMp3kCgTvHRipcBOSVUjxTKRC9ZvXuxt
	 HDGQaCn6OhevM2WFpOhZWhlbhDjpSOwU1OgwY/dqjHHSAMVqaWvnVB9J3LHE1RCBU5rlh
	 b/4ciK+y4yxcvoPYZEtJIcLQejtYQxmtXWk5r+PfJcu9WQFPD6E9Igl6V9HuRV9VA5CYP
	 M596TSJ+7NP/8HO+IYGLa2EMcmFkBwcMh+5LNMik0yPqdzn8Bl9QSS4JyB88MMs2wsw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796751205;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Message-ID:Date:
	 User-Agent:Subject:To:Cc:References:From:Content-Language:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=NlWBJogo0HNsJvovqlVYVqVi6X9lOKsfw1m/icv3PZY=;
	b=DQazvTJC30pkO6mJM/FB1c24mYXZ/IqJHR6dll1i4XNQN6L5qQVK402BFrWTTm2dViyx
	 8XFuhrRRvafmqVWp+Azx8AgGkSUFKndYWH/4mIMdQ0706kTCGt0bS+Cm/ey1cSuvQkHl9
	 IY+gIHv7PWLJ38AsHLksRJn3GeF+J01egn2FZlDZXohT4nZLsZRYsz7jMMnn/v6f827AJ
	 pgZzRG5NX0bGU0hFMCIwxazW/4CwJEY6lLJ4pXHpRxV2pw4NaaQHBPIWiZN9l6oY0a5+6
	 40HbVSKCo2TeAWApn5wbYbFagPeBwm5Euv1wYwX3H1rtLqQ3prXkzSoPwYt0tv6/NZQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=amd.com;
	spf=fail smtp.mailfrom=amd.com;
	dkim=pass header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BRSwxXz8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.193.12
Received: from CH1PR05CU001.outbound.protection.outlook.com (mail-northcentralusazon11010012.outbound.protection.outlook.com [52.101.193.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D81B4606A339;
	Tue,  8 Dec 2026 17:33:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D81B4606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=amd.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=amd.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=amd.com header.i=@amd.com header.a=rsa-sha256 header.s=selector1 header.b=BRSwxXz8
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kIfM/fLvFYX5ACN/OW0RQASNEjz2y5OgZ4aeN6mslLIzskbVnOpm9VsjG+aXjm2qWcfYEkMeyzK1FYEsSrF5WPY6RnTCQudh8bf9aKnRgaXErCKF609N9Yn1OsFut9xE6Iij/TAn5kCrgn3Hr35aIDsdmhtbLqSzZNqLuwUuStXj7trAFjqkPZRLxiaDKGxhqTj/MLONcHduV7euAsmbnEwgiMvdCUlmKRUTuVnkaGmWJXlO2hB+fFKhtZ6WGrxM7idfSGOC0OkrigGakn0csBQEJ+SOe3Gc3MmuTiGNjZr+klPc6mkLwGUOrmYq2+c6/4/avLIlq3M/7YY+vGy0nw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NlWBJogo0HNsJvovqlVYVqVi6X9lOKsfw1m/icv3PZY=;
 b=hzxjtYyQ4YHQOeZb/8VTGedoq66wY3oM8918jIHSPdJliGfNGEQcWVqakAp7ihI6FzwDshpiBszN7wWFfEARUCCeKgXezDCVCr8/wOdmuJlXmb63U1NKxUdPp3DYrEEfbcWb4he+sVP+L7dRFByBj1SAhn+R+lSBMcQZ8rghNHhqtJvuyme8vDD/gGDBDCjAqP64O+DI6skGhUZI2eR2GyKCzA5KCop3yr9qKYJf64pWNQ+2AglBBDszBXxSo0YflGWZWoN/BkcMFYzBV2Js5pz7IunrC2bQL6gHmKnNJPJnFoV0kcC6OXGDjz61zvhnKvi+yrxb1Lrs1i9ZFBhQ+A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=amd.com; dmarc=pass action=none header.from=amd.com; dkim=pass
 header.d=amd.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=amd.com; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=NlWBJogo0HNsJvovqlVYVqVi6X9lOKsfw1m/icv3PZY=;
 b=BRSwxXz8yTmiZh0N4FcD/b2rY4xgzyqpG9uRToIPlORqg3odW6z9lAayneLlOI7a3g7inT3zconPWctC7zXhEw/UMoXk37UFVjxjmRFZfZAMbf+D256jJSoO9nEjjEL5sWfUeG0bAqtDbz+F2CjmOJpJqhNuF6yzUYoCU9sQqcc=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=amd.com;
Received: from SN7PR12MB8131.namprd12.prod.outlook.com (2603:10b6:806:32d::12)
 by CYXPR12MB9277.namprd12.prod.outlook.com (2603:10b6:930:d8::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 17:33:20 +0000
Received: from SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46]) by SN7PR12MB8131.namprd12.prod.outlook.com
 ([fe80::c2dd:62c5:67fe:aa46%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 17:33:20 +0000
Message-ID: <007400f5-e6fe-4bee-9b12-269d63eb2e13@amd.com>
Date: Tue, 8 Dec 2026 11:33:16 -0600
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH tsm 4/4] attestation: Move AMD SEV Guest tsm_report driver
To: Jason Gunthorpe <jgg@nvidia.com>, Borislav Petkov <bp@alien8.de>
Cc: Michael Roth <michael.roth@amd.com>, Alexey Kardashevskiy <aik@amd.com>,
 "Aneesh Kumar K.V" <aneesh.kumar@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Dave Hansen <dave.hansen@linux.intel.com>,
 "H. Peter Anvin" <hpa@zytor.com>, Kiryl Shutsemau <kas@kernel.org>,
 kvm@vger.kernel.org, linux-coco@lists.linux.dev, linux-doc@vger.kernel.org,
 linux-kselftest@vger.kernel.org, Lukas Wunner <lukas@wunner.de>,
 Ingo Molnar <mingo@redhat.com>, Randy Dunlap <rdunlap@infradead.org>,
 Rick Edgecombe <rick.p.edgecombe@intel.com>, Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Thomas Gleixner <tglx@kernel.org>,
 x86@kernel.org, Jiri Pirko <jiri@resnulli.us>, patches@lists.linux.dev,
 Yeoreum Yun <yeoreum.yun@arm.com>
References: <0-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <4-v1-56c8df81fd64+16c-att_start_jgg@nvidia.com>
 <20261201030553.GIaw45kbbzhKzVJ1gr@fat_crate.local>
 <20261201130704.GE114472@nvidia.com> <20261208155029.GA945960@nvidia.com>
From: Tom Lendacky <thomas.lendacky@amd.com>
Content-Language: en-US
Autocrypt: addr=thomas.lendacky@amd.com; keydata=
 xsFNBFaNZYkBEADxg5OW/ajpUG7zgnUQPsMqWPjeAxtu4YH3lCUjWWcbUgc2qDGAijsLTFv1
 kEbaJdblwYs28z3chM7QkfCGMSM29JWR1fSwPH18WyAA84YtxfPD8bfb1Exwo0CRw1RLRScn
 6aJhsZJFLKyVeaPO1eequEsFQurRhLyAfgaH9iazmOVZZmxsGiNRJkQv4YnM2rZYi+4vWnxN
 1ebHf4S1puN0xzQsULhG3rUyV2uIsqBFtlxZ8/r9MwOJ2mvyTXHzHdJBViOalZAUo7VFt3Fb
 aNkR5OR65eTL0ViQiRgFfPDBgkFCSlaxZvc7qSOcrhol160bK87qn0SbYLfplwiXZY/b/+ez
 0zBtIt+uhZJ38HnOLWdda/8kuLX3qhGL5aNz1AeqcE5TW4D8v9ndYeAXFhQI7kbOhr0ruUpA
 udREH98EmVJsADuq0RBcIEkojnme4wVDoFt1EG93YOnqMuif76YGEl3iv9tYcESEeLNruDN6
 LDbE8blkR3151tdg8IkgREJ+dK+q0p9UsGfdd+H7pni6Jjcxz8mjKCx6wAuzvArA0Ciq+Scg
 hfIgoiYQegZjh2vF2lCUzWWatXJoy7IzeAB5LDl/E9vz72cVD8CwQZoEx4PCsHslVpW6A/6U
 NRAz6ShU77jkoYoI4hoGC7qZcwy84mmJqRygFnb8dOjHI1KxqQARAQABzSZUb20gTGVuZGFj
 a3kgPHRob21hcy5sZW5kYWNreUBhbWQuY29tPsLBmQQTAQoAQwIbIwcLCQgHAwIBBhUIAgkK
 CwQWAgMBAh4BAheAAhkBFiEE3Vil58OMFCw3iBv13v+a5E8wTVMFAmkbaKgFCRZQah8ACgkQ
 3v+a5E8wTVPFyg//UYANiuHfxxJET8D6p/vIV0xYcf1SXCG78M+5amqcE/4cCIJWyAT3A1nP
 zwyQIaIjUlGsXQtNgC1uVteCnMNJCjVQm0nLlJ9IVtXxzRg0QKjuSdZxuL5jrIon4xW9hTJR
 94i2v3Fx5UWyP2TB6qZOcB0jgh0l01GHF9/DVJbmQlpvQB4Z1uNv09Q7En6EXi28TSv0Ffd1
 p8vKqxwz7CMeAeZpn5i7s1QE/mQtdkyAmhuGD12tNbWzFamrDD1Kq3Em4TIFko0+k5+oQAAf
 JFaZc1c0D4GtXwvv4y+ssI0eZuOBXapUHeNNVf3JGuF6ZPLNPAe5gMQrmsJinEArVYRQCuDA
 BZakbKw9YJpGhnSVeCl2zSHcVgXuDs4J2ONxdsGynYv5cjPb4XTYPaE1CZH7Vy1tqma8eErG
 rcCyP1seloaC1UQcp8UDAyEaBjh3EqvTvgl+SppHz3im0gPJgR9km95BA8iGx9zqDuceATBc
 +A007+XxdFIsifMGlus0DKPmNAJaLkEEUMedBBxH3bwQ+z8tmWHisCZQJpUeGkwttD1LK/xn
 KRnu8AQpSJBB2oKAX1VtLRn8zLQdGmshxvsLUkKdrNE6NddhhfULqufNBqul0rrHGDdKdTLr
 cK5o2dsf9WlC4dHU2PiXP7RCjs1E5Ke0ycShDbDY5Zeep/yhNWLOwU0EVo1liQEQAL7ybY01
 hvEg6pOh2G1Q+/ZWmyii8xhQ0sPjvEXWb5MWvIh7RxD9V5Zv144EtbIABtR0Tws7xDObe7bb
 r9nlSxZPur+JDsFmtywgkd778G0nDt3i7szqzcQPOcR03U7XPDTBJXDpNwVV+L8xvx5gsr2I
 bhiBQd9iX8kap5k3I6wfBSZm1ZgWGQb2mbiuqODPzfzNdKr/MCtxWEsWOAf/ClFcyr+c/Eh2
 +gXgC5Keh2ZIb/xO+1CrTC3Sg9l9Hs5DG3CplCbVKWmaL1y7mdCiSt2b/dXE0K1nJR9ZyRGO
 lfwZw1aFPHT+Ay5p6rZGzadvu7ypBoTwp62R1o456js7CyIg81O61ojiDXLUGxZN/BEYNDC9
 n9q1PyfMrD42LtvOP6ZRtBeSPEH5G/5pIt4FVit0Y4wTrpG7mjBM06kHd6V+pflB8GRxTq5M
 7mzLFjILUl9/BJjzYBzesspbeoT/G7e5JqbiLWXFYOeg6XJ/iOCMLdd9RL46JXYJsBZnjZD8
 Rn6KVO7pqs5J9K/nJDVyCdf8JnYD5Rq6OOmgP/zDnbSUSOZWrHQWQ8v3Ef665jpoXNq+Zyob
 pfbeihuWfBhprWUk0P/m+cnR2qeE4yXYl4qCcWAkRyGRu2zgIwXAOXCHTqy9TW10LGq1+04+
 LmJHwpAABSLtr7Jgh4erWXi9mFoRABEBAAHCwXwEGAEKACYCGwwWIQTdWKXnw4wULDeIG/Xe
 /5rkTzBNUwUCaRto5wUJFlBqXgAKCRDe/5rkTzBNUw4/EAClG106SeHXiJ+ka6aeHysDNVgZ
 8pUbB2f8dWI7kzD5AZ5kLENnsi1MzJRYBwtg/vVVorZh6tavUwcIvsao+TnV57gXAWr6sKIc
 xyipxRVEXmHts22I6vL1DirLAoOLAwWilkM+JzbVE3MMvC+cCVnMzzchrMYDTqn1mjCCwiIe
 u5oop+K/RgeHYPsraumyA9/kj8iazrLM+lORukCNM7+wlRClcY8TGX+VllANym9B6FMxsJ5z
 Q7JeeXIgyGlcBRME+m3g40HfIl+zM674gjv2Lk+KjS759KlX27mQfgnAPX4tnjLcmpSQJ77I
 Qg+Azi/Qloiw7L/WsmxEO5ureFgGIYDQQUeM1Qnk76K5Z3Nm8MLHtjw3Q7kXHrbYn7tfWh4B
 7w5Lwh6NoF88AGpUrosARVvIAd93oo0B9p40Or4c5Jao1qqsmmCCD0dl7WTJCboYTa2OWd99
 oxS7ujw2t1WMPD0cmriyeaFZnT5cjGbhkA+uQGuT0dMQJdLqW3HRwWxyiGU/jZUFjHGFmUrj
 qFAgP+x+ODm6/SYn0LE0VLbYuEGfyx5XcdNnSvww1NLUxSvuShcJMII0bSgP3+KJtFqrUx9z
 l+/NCGvn/wMy6NpYUpRSOmsqVv0N71LbtXnHRrJ42LzWiRW2I5IWsb1TfdMAyVToHPNaEb0i
 WiyqywZI5g==
In-Reply-To: <20261208155029.GA945960@nvidia.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: CH8P221CA0004.NAMP221.PROD.OUTLOOK.COM
 (2603:10b6:610:25c::14) To SN7PR12MB8131.namprd12.prod.outlook.com
 (2603:10b6:806:32d::12)
X-Mailing-List: patches@lists.linux.dev
List-Id: <patches.lists.linux.dev>
List-Post: <mailto:patches@lists.linux.dev>
List-Help: <mailto:patches+help@lists.linux.dev>
List-Subscribe: <mailto:patches+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:patches+unsubscribe@lists.linux.dev>
List-Owner: <mailto:patches+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN7PR12MB8131:EE_|CYXPR12MB9277:EE_
X-MS-Office365-Filtering-Correlation-Id: da6821ef-fcdb-4cc9-2afe-08df555159f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|1800799024|7416014|23010399003|366016|4143699003|11063799006|22082099003|18002099003|10067099003|56012099006|261028144727099003|261021135927099003|261026140227099003|261009223027099003|261022075727099003|261022105027099003|261026121527099003;
X-Microsoft-Antispam-Message-Info:
	kQHWf7M2lqsV33hqZH2WYVx0LMwnGb2zCoOB2zsXifm1NkIoC/81fdMzWNDZ53pvbkNl8qkSbOtxYh2kTA/Vzi7Y8jRHcMbNhi96xeZQaTLUu/f4cMahjNY/1QcgzBAPOgT0UBVGhWYXnqSLnbYdLoFxMq32BP9YpiWyTqkecvPbFN1w0ckynSQIX9/EdHlZseoHe3CvqldVYYl6vm0a/IVmUIqHFK3Tm9YV2+ke5n9cMXZXgU2oO5Xhy+V8VyzjO7FYiBiCVDSdVBkGs97pUFgWafQ+4AptfQ1t3YtC8+dWzG1STLkDc0zOrIzbndZARwbdeYU/ePQd7j89O06rBQaXGsyvlMcK6hAQ/tn3mL3Yb8ejj6dY3L2NtG+UYF5Ia/Do+O4vmfG6FyztGLWR7ts0xN99/w/DhSd2Z2d8TioYJSnVFR9gCtu5vE2JhDZwKzc0eA6O/hgQZ+9ozmsVl9eDzci8Jzi/jpJqKB6zlP5kfLuI8JZWuQPLPsxVAyAMqMQ4XR8t5h9oHdHvn/NRfZPfB2P4AFLpCRgYKgpMoi1Jj+YwABrW7T8dUdpOYa9ezbw/0PaoXul7C9LExmHIJymdbyHxZk4E4R68b5Ot9pdRyZW4qGkuM4M+/47jiRkE
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN7PR12MB8131.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(1800799024)(7416014)(23010399003)(366016)(4143699003)(11063799006)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261021135927099003)(261026140227099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026121527099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?utf-8?B?MjJWdWZZcmRkTGFxdzVxY0l4bVlPdm1mcFpacklMT3l5VkNqL2JaYUpwK0pM?=
 =?utf-8?B?VTJmQzZtbXVrcDRYQ1hra0wyZ1IwS28zYlVVb2c3SFhKR0RBQ1FMUlR4WDVH?=
 =?utf-8?B?b3JTc1N0eWtYVG94eVkzVWxhaXl2elFGUUtQSUlRcmhOMFgwNFNYQzRMVjFY?=
 =?utf-8?B?RDRJNnJOam5xTkU1NHNNWDkwU1JSdWdCdjJKR09KZ2dqaHF2Z0lXUndtSGRE?=
 =?utf-8?B?SFJGcnAwUmpJMHcxQTlZNDltZjlYZXluUHAwZFBLdTIwT1ZiN2ZtU1VvT3Fy?=
 =?utf-8?B?S3lwbGV1dkcyNXBBaFBMU1R5aitnZ2c2UFNQNXVQVERyNGo0NTBKQThFOU53?=
 =?utf-8?B?aGkreDRmNWFqTit4bXlzTUUwRXpnYitOZ3ZQSDBvOWUvNUxRZEtWNUFoNktV?=
 =?utf-8?B?aFFBRW0xbzhSN05EL2NZZDNFNVVpdEIyZUZsZUxxUklSb1NRRXVFT1NWaTlZ?=
 =?utf-8?B?ZUllZVhXck1Cd3oxQVI2QVI5aFI0OVNCNW02SUtpSkdLSC9xbEJsZU5VNm9E?=
 =?utf-8?B?cWgvdFdjMFUyNC9sdGtXUStzaG5ITGhrbnhNekVrYk9UUHp6MGZ5cU1IK29D?=
 =?utf-8?B?MTJCVnlwU3k2ajhBc3Rya1Y4VnhuZ3hRZEVwSi95cDJ4S3pCV0JPM1J2YnpU?=
 =?utf-8?B?QWM4NFBtbjhHbDJPWVBFOHdKbmRUUlVaQlhkdDlGbTNGTUpOVnJnaXVKejl0?=
 =?utf-8?B?L0t3bm5NcldVSUQvdGN4MldBaWdnajBuSi9xT2pvVkVQN3A2cjJ2Z2NITlFE?=
 =?utf-8?B?VDRxaVZScTRXeC8xaVJFM0JDSUIzUkticmw4SmNncVh5MDdvTkFvMnJmcitT?=
 =?utf-8?B?WjRicjZZclZlOTBrc3NmRGVEK09CUlBVRy9QRkJhdXhYYkt1bWg5dkg4U1dv?=
 =?utf-8?B?dnp6MTIvUGNJOTVlYVdMNk9NbU54akpYSEVNa25UT0taVCtwRkpJcWp3aDFF?=
 =?utf-8?B?aFNCZG1CSTgwcnNoclkrekpLMGJXM1pHcm5zMW9zclVwUTg4Z29YRXgzT2JX?=
 =?utf-8?B?QVZGRGd0SytPNWxlNXFldXdnakV3aHlUMk94K0pnVDNIelRTK1ljNUxTMFll?=
 =?utf-8?B?ZEc4T3diR3R6L0VubkRtQnZIcFBpdGlnaGlvbUpNUFMrQlJ4MytBWWlMN2Nr?=
 =?utf-8?B?QmNkdUEwM2haUnJ3ZzhDSlhOZ0FVNVhTbmVYQUlXcGZFVUZ4c3BuTFVhaDR3?=
 =?utf-8?B?NnFMcUhCb2dIRFo1dmhUSVhYNno4TGpXUm5SdDVzZTFidHJRV2pHbTRvTTRS?=
 =?utf-8?B?T2hJdVNNejlVV0hWM2MxUWtkbmdLaFZlZUlwcVBvczZVMEtNdHhKYmYvZmFo?=
 =?utf-8?B?cS9CTWgrZ2taUFNTdVNhbk1haml2WExKWlNWTXZrTnZ1RU0vanBsbExvZU1J?=
 =?utf-8?B?eUpkcDl2YWJDQ3NxK25mQTZVdmFaRTlndEVZNGFMa3dKWkxiamwzNGg5NHRM?=
 =?utf-8?B?MTR6bDBFRVR5eHp2bGhZNWNydjJtUFQyYmowNHpSWGdIbjJZbzkvd09JRm1F?=
 =?utf-8?B?VHYzYTJtS3h2RHJjQXRxMXlNN1ppRjdjTlhBemk2QUhCeHY1ZzFZMjBMYkRk?=
 =?utf-8?B?Y2NsUVg1QlAyTVdkWTNDSmRxY0hDUDRCdDJiTklJMFFwOXlvNjQyeWZaQnk0?=
 =?utf-8?B?QmZNdEhHaFVkN0ZmdTBFWUQ0Vm5MWUdGbUU4SnpvekhGY2liQ2pkdzFNUWJJ?=
 =?utf-8?B?Q2k3OG5YZUNrSXEreGE1NmxjQ20rVmNhOHd6dEh1dEpEVkRSWHNBUFk1MGV2?=
 =?utf-8?B?NmVYdjVtZVRRQ0JwQWJ0RjZGa0gwc3JPZ3p0Y3hTSzNwVk1Fck8xTGtrdXkv?=
 =?utf-8?B?MDRTaStaTVRIWUR0ZkVYSUxya25mWllZU1pUdUhzMmhROWZPckJQNHQ2a1V4?=
 =?utf-8?B?SFA2Vms4eGR2b0VvRzN5WE9OWUJKbVdIdTI5Q0tOR0JXcFVzVURnTWgydnlO?=
 =?utf-8?B?aWF4OVhPdHVickN6eGtrQTAxb3BlMlNHVjRSdTZFNzNlK2lId0JyczExOVJC?=
 =?utf-8?B?Y3dmSCtRMnZrUUpkN3JLT2s0ajRBZWpITXJ3a2RyRWtOdDRaZlRjdHVaTi9S?=
 =?utf-8?B?MGdWYkZ2Q1NOQ2JWYjdHdjdsOExBRStGck5wUTdsRGtleW8vYU9wdlF2RFRQ?=
 =?utf-8?B?dTRXeDgxRjZjV0JwMmtwSW9TK0xBTXlFekNGbm5CQTVtcXF0T1dmS3Y3dGRN?=
 =?utf-8?B?QStmc0pnSzdLNks5L1dLUXcrdDBXbjhsbm80b3pVMVVIbFVEOGNhSWZhQ01Q?=
 =?utf-8?B?YTFCT3BxeTU0dy9TdWtkaFN5Q1JTeHJJTWFuUFRCRXdSaHI1L0h0K0ZIbnJK?=
 =?utf-8?Q?FITbAdJyQ1sBocYFNC?=
X-OriginatorOrg: amd.com
X-MS-Exchange-CrossTenant-Network-Message-Id: da6821ef-fcdb-4cc9-2afe-08df555159f5
X-MS-Exchange-CrossTenant-AuthSource: SN7PR12MB8131.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 17:33:20.3486
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 3dd8961f-e488-4e60-8e11-a82d994e183d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GxaVjf7isWrsctCwe3RwrvC2x5MospGqEyRdQ/KQ7BxBwU9JgEYchvOsybbh6hFsHfafm5hosMPm7g3zj8ZR4g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYXPR12MB9277

On 12/8/26 09:50, Jason Gunthorpe wrote:
> On Tue, Dec 01, 2026 at 09:07:04AM -0400, Jason Gunthorpe wrote:
>> On Mon, Nov 30, 2026 at 07:05:53PM -0800, Borislav Petkov wrote:
>>> On Mon, Nov 30, 2026 at 08:52:24PM -0400, Jason Gunthorpe wrote:
>>>> sev-guest.c is the driver for the Root of Trust inside the PSP accessed
>>>> by confidential VMs.
>>>
>>> "The driver provides userspace interface to communicate with the PSP to
>>> request the attestation report and more."
>>>
>>> So "and more" is no more?
>>
>> What do you mean? The weird misc device is still there, but other than
>> the symmetric key derivation it is already all absorbed into
>> tsm_report and should be obsoleted.
>>
>> Is there some other "and more" I missed?
> 
> Are we good on this now, I'd like to pick up this series.

Sashiko has some good points [1]

The Kconfig option name changes from CONFIG_SEV_GUEST to
CONFIG_ATTESTATION_AMD_SEV_GUEST (which is a pain for distros) as well as
the default for that option.

And the module name changes from sev-guest to attestation_amd_sev_guest.

[1] https://lore.kernel.org/all/sashiko-outbox-242304@kernel.org/#t

Thanks,
Tom

> 
> I think there is a good sketch here on how to do the pTPM items Tom is
> working on
> 
> Jason

